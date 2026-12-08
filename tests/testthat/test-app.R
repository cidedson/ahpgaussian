test_that("app helpers rebuild the decision matrix", {
  d <- app_split(cellphones)
  expect_equal(d$mins, c("Price", "Weight"))
  m <- app_matrix(d$values, d$mins)
  expect_equal(ahpgaussian(m)$table3, ahpgaussian(cellphones)$table3)

  b <- app_blank("A, B", "X, Y, Z")
  expect_equal(b$values$criteria, c("A", "B"))
  expect_named(b$values, c("criteria", "X", "Y", "Z"))

  # The generated R code reproduces the same ranking
  code <- app_code(m)
  env <- new.env()
  eval(parse(text = sub("library(AHPGaussian)", "", code, fixed = TRUE)),
       envir = env)
  expect_equal(env$res$table3, ahpgaussian(cellphones)$table3)
})

test_that("app reads CSV files with ; and decimal comma", {
  path <- tempfile(fileext = ".csv")
  writeLines(c("criterio;A;B;min_max", "custo;1,5;2;min", "nota;8;9,5;max"), path)
  d <- app_read_csv(path, sep = ";", dec = ",")
  expect_equal(d$values$A, c(1.5, 8))
  expect_equal(d$mins, "custo")
})

test_that("app server computes results and reacts to min criteria", {
  skip_if_not_installed("shiny")
  skip_if_not_installed("bslib")
  skip_if_not_installed("DT")

  shiny::testServer(app_server(app_split(cellphones)), {
    session$setInputs(source = "cellphones",
                      mins = c("Price", "Weight"))
    expect_equal(output$best, "Xiaomi")
    expect_equal(output$top_criterion, "Price")

    # Maximizing every criterion changes the result
    session$setInputs(mins = character(0))
    expect_equal(output$best, "iPhone")

    session$setInputs(source = "warships")
    expect_s3_class(result(), "ahpgaussian")
  })
})

test_that("app UI builds", {
  skip_if_not_installed("shiny")
  skip_if_not_installed("bslib")
  skip_if_not_installed("DT")
  expect_s3_class(ahp_app_object(), "shiny.appobj")
})
