#' Interactive AHP Gaussian app (Shiny)
#'
#' Opens a point-and-click app to run the AHP Gaussian method without writing
#' code: load an example, upload a CSV or start from scratch, edit the
#' decision matrix, tick which criteria should be minimized (costs), and see
#' the criteria weights, the ranking and the charts update instantly. The app
#' also shows the R code that reproduces the result and lets you download it.
#'
#' The app needs the packages \pkg{shiny}, \pkg{bslib} and \pkg{DT}, which
#' are suggested (not required) by AHPGaussian.
#'
#' @param data Optional decision matrix (same format as [ahpgaussian()]) to
#'   open the app with. If `NULL`, the app starts with the `cellphones`
#'   example.
#' @param launch.browser Open the app in the browser? Defaults to
#'   `interactive()`.
#' @param ... Other arguments passed to [shiny::runApp()], such as `port`.
#'
#' @return Called for its side effect (runs the app). Returns the value
#'   returned by [shiny::runApp()] when the app is closed.
#' @examples
#' if (interactive()) {
#'   ahp_app()
#'   ahp_app(warships)
#' }
#' @export
ahp_app <- function(data = NULL, launch.browser = interactive(), ...) {
  check_app_packages()
  app <- ahp_app_object(data)
  shiny::runApp(app, launch.browser = launch.browser, ...)
}

check_app_packages <- function() {
  needed <- c("shiny", "bslib", "DT")
  missing <- needed[!vapply(needed, requireNamespace, logical(1), quietly = TRUE)]
  if (length(missing) > 0) {
    stop("ahp_app() needs the package(s) ",
         paste0("'", missing, "'", collapse = ", "), ". Install with:\n",
         "install.packages(c(", paste0("\"", missing, "\"", collapse = ", "), "))",
         call. = FALSE)
  }
  invisible(TRUE)
}

# Builds the shinyApp object (kept separate from ahp_app() so it can be tested)
ahp_app_object <- function(data = NULL) {
  start <- if (is.null(data)) app_example("cellphones") else app_split(data)
  shiny::shinyApp(ui = app_ui(), server = app_server(start))
}

# ---- Helpers (pure functions, no Shiny) -----------------------------------

app_example <- function(name) {
  env <- new.env()
  utils::data(list = name, package = "AHPGaussian", envir = env)
  app_split(env[[name]])
}

# Splits a decision matrix into the values table and the "min" criteria
app_split <- function(x) {
  x <- as.data.frame(x, stringsAsFactors = FALSE)
  mm_col <- if ("min_max" %in% names(x)) "min_max" else NULL
  crit_col <- setdiff(names(x), mm_col)[1]
  values <- x[setdiff(names(x), mm_col)]
  names(values)[1] <- "criteria"
  values$criteria <- as.character(values$criteria)
  mins <- if (is.null(mm_col)) {
    character(0)
  } else {
    values$criteria[tolower(trimws(x[[mm_col]])) == "min"]
  }
  list(values = values, mins = mins)
}

app_blank <- function(criteria, alternatives) {
  criteria <- app_names(criteria, "Criterion")
  alternatives <- app_names(alternatives, "Alternative")
  values <- data.frame(criteria = criteria, stringsAsFactors = FALSE)
  for (a in alternatives) values[[a]] <- 1
  list(values = values, mins = character(0))
}

app_names <- function(text, prefix) {
  out <- trimws(strsplit(text, ",", fixed = TRUE)[[1]])
  out <- out[out != ""]
  if (length(out) == 0) out <- paste(prefix, 1:2)
  make.unique(out, sep = "_")
}

# Rebuilds the decision matrix that ahpgaussian() expects
app_matrix <- function(values, mins) {
  out <- values
  out$min_max <- ifelse(out$criteria %in% mins, "min", "max")
  out
}

app_read_csv <- function(path, sep = ",", dec = ".") {
  x <- utils::read.csv(path, sep = sep, dec = dec, check.names = FALSE,
                       stringsAsFactors = FALSE, strip.white = TRUE)
  app_split(x)
}

# R code that reproduces the current analysis
app_code <- function(matrix) {
  cols <- vapply(names(matrix), function(nm) {
    v <- matrix[[nm]]
    vals <- if (is.numeric(v)) {
      paste(format(v, scientific = FALSE, trim = TRUE), collapse = ", ")
    } else {
      paste0("\"", v, "\"", collapse = ", ")
    }
    paste0("  ", if (make.names(nm) == nm) nm else paste0("`", nm, "`"),
           " = c(", vals, ")")
  }, character(1))
  paste0(
    "library(AHPGaussian)\n\n",
    "decision <- data.frame(\n", paste(cols, collapse = ",\n"),
    ",\n  check.names = FALSE\n)\n\n",
    "res <- ahpgaussian(decision)\n",
    "ahp_weights(res)\n",
    "ahp_ranking(res)\n",
    "plot(res)\n",
    "plot(res, type = \"weights\")\n"
  )
}

# ---- UI --------------------------------------------------------------------

app_ui <- function() {
  sidebar <- bslib::sidebar(
    width = 320,
    shiny::radioButtons(
      "source", "1. Data",
      choices = c("Example: cellphones" = "cellphones",
                  "Example: warships" = "warships",
                  "Upload a CSV" = "upload",
                  "Start from scratch" = "blank"),
      selected = "cellphones"
    ),
    shiny::conditionalPanel(
      "input.source == 'upload'",
      shiny::fileInput("file", NULL, accept = c(".csv", ".txt")),
      shiny::fluidRow(
        shiny::column(6, shiny::selectInput("sep", "Separator",
                                            c("Comma" = ",", "Semicolon" = ";", "Tab" = "\t"))),
        shiny::column(6, shiny::selectInput("dec", "Decimal", c("Point" = ".", "Comma" = ",")))
      ),
      shiny::helpText("First column: criteria. Other columns: alternatives.",
                      "An optional 'min_max' column marks min/max.")
    ),
    shiny::conditionalPanel(
      "input.source == 'blank'",
      shiny::textInput("crit_names", "Criteria (comma-separated)",
                       "Price, Quality, Delivery time"),
      shiny::textInput("alt_names", "Alternatives (comma-separated)",
                       "Supplier A, Supplier B, Supplier C"),
      shiny::actionButton("make_blank", "Create matrix", class = "btn-primary")
    ),
    shiny::checkboxGroupInput(
      "mins", "2. Criteria to minimize (costs)",
      choices = character(0)
    ),
    shiny::helpText("Unticked criteria are maximized (the higher the better)."),
    shiny::downloadButton("download", "Download results (CSV)")
  )

  bslib::page_sidebar(
    title = "AHP Gaussian",
    sidebar = sidebar,
    shiny::uiOutput("error"),
    bslib::layout_columns(
      fill = FALSE,
      bslib::value_box(title = "Best alternative",
                       value = shiny::textOutput("best")),
      bslib::value_box(title = "Most important criterion",
                       value = shiny::textOutput("top_criterion"))
    ),
    bslib::navset_card_tab(
      bslib::nav_panel(
        "3. Edit the matrix",
        shiny::helpText("Double-click a cell to edit it."),
        DT::DTOutput("matrix")
      ),
      bslib::nav_panel(
        "Ranking",
        shiny::plotOutput("plot_ranking", height = "320px"),
        shiny::tableOutput("ranking")
      ),
      bslib::nav_panel(
        "Weights",
        shiny::plotOutput("plot_weights", height = "320px"),
        shiny::tableOutput("weights")
      ),
      bslib::nav_panel(
        "R code",
        shiny::helpText("Copy this code to reproduce the analysis in R."),
        shiny::verbatimTextOutput("code")
      )
    )
  )
}

# ---- Server ----------------------------------------------------------------

app_server <- function(start) {
  force(start)
  function(input, output, session) {
    values <- shiny::reactiveVal(start$values)

    set_data <- function(d) {
      values(d$values)
      shiny::updateCheckboxGroupInput(session, "mins",
                                      choices = d$values$criteria,
                                      selected = d$mins)
    }

    # Initial data
    shiny::observeEvent(TRUE, set_data(start), once = TRUE)

    shiny::observeEvent(input$source, {
      if (input$source %in% c("cellphones", "warships")) {
        set_data(app_example(input$source))
      }
    }, ignoreInit = TRUE)

    shiny::observeEvent(list(input$file, input$sep, input$dec), {
      shiny::req(input$source == "upload", input$file)
      d <- tryCatch(app_read_csv(input$file$datapath, input$sep, input$dec),
                    error = function(e) NULL)
      if (is.null(d)) {
        shiny::showNotification("Could not read the file. Check the separator.",
                                type = "error")
      } else {
        set_data(d)
      }
    })

    shiny::observeEvent(input$make_blank, {
      set_data(app_blank(input$crit_names, input$alt_names))
    })

    # Cell edits
    shiny::observeEvent(input$matrix_cell_edit, {
      edit <- input$matrix_cell_edit
      v <- values()
      old_crit <- v$criteria
      v <- DT::editData(v, edit, rownames = FALSE)
      for (j in seq_along(v)[-1]) {
        v[[j]] <- suppressWarnings(as.numeric(v[[j]]))
      }
      values(v)
      if (!identical(old_crit, v$criteria)) {
        mins <- v$criteria[old_crit %in% input$mins]
        shiny::updateCheckboxGroupInput(session, "mins",
                                        choices = v$criteria, selected = mins)
      }
    })

    decision <- shiny::reactive(app_matrix(values(), input$mins))

    result <- shiny::reactive({
      tryCatch(ahpgaussian(decision()), error = function(e) e)
    })

    ok <- shiny::reactive({
      res <- result()
      shiny::validate(shiny::need(inherits(res, "ahpgaussian"),
                                  "Fix the matrix to see results."))
      res
    })

    output$error <- shiny::renderUI({
      res <- result()
      if (inherits(res, "error")) {
        shiny::div(class = "alert alert-danger", conditionMessage(res))
      }
    })

    output$matrix <- DT::renderDT({
      DT::datatable(values(), rownames = FALSE, editable = "cell",
                    selection = "none",
                    options = list(dom = "t", paging = FALSE, ordering = FALSE))
    })

    output$best <- shiny::renderText(ahp_ranking(ok())$alternative[1])
    output$top_criterion <- shiny::renderText(ahp_weights(ok())$criteria[1])
    output$plot_ranking <- shiny::renderPlot(plot(ok()))
    output$plot_weights <- shiny::renderPlot(plot(ok(), type = "weights"))
    output$ranking <- shiny::renderTable(ahp_ranking(ok()), digits = 4)
    output$weights <- shiny::renderTable(ahp_weights(ok()), digits = 4)
    output$code <- shiny::renderText(app_code(decision()))

    output$download <- shiny::downloadHandler(
      filename = function() "ahpgaussian_results.csv",
      content = function(file) {
        res <- ok()
        rk <- ahp_ranking(res)
        wt <- ahp_weights(res)
        out <- rbind(
          data.frame(table = "ranking", name = rk$alternative,
                     value = rk$score, rank = rk$rank),
          data.frame(table = "weights", name = wt$criteria,
                     value = wt$weight, rank = seq_len(nrow(wt)))
        )
        utils::write.csv(out, file, row.names = FALSE)
      }
    )
  }
}
