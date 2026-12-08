# Internal helpers to check and standardise the decision matrix before the
# AHP-Gaussian calculations. Bad inputs used to run silently and return a
# wrong ranking (e.g. "Min" read as "max", NA or zero values dropped).

validate_decision_matrix <- function(x) {
  if (!is.data.frame(x)) {
    stop("`x` must be a data.frame, not an object of class '",
         class(x)[1], "'.", call. = FALSE)
  }
  if (ncol(x) < 4) {
    stop("`x` needs at least 4 columns: criteria, two or more alternatives ",
         "and `min_max`.", call. = FALSE)
  }
  if (nrow(x) < 1) {
    stop("`x` has no rows (criteria).", call. = FALSE)
  }

  # `min_max` is found by name; if absent, the last column is used.
  mm_col <- if ("min_max" %in% names(x)) "min_max" else names(x)[ncol(x)]
  # The first column (other than `min_max`) holds the criteria names.
  crit_col <- setdiff(names(x), mm_col)[1]
  alt_cols <- setdiff(names(x), c(crit_col, mm_col))

  if (length(alt_cols) < 2) {
    stop("`x` needs at least two alternatives (numeric columns).", call. = FALSE)
  }

  min_max <- tolower(trimws(as.character(x[[mm_col]])))
  bad_mm <- is.na(min_max) | !min_max %in% c("min", "max")
  if (any(bad_mm)) {
    stop("Column `", mm_col, "` must contain only \"min\" or \"max\". ",
         "Invalid value(s) in row(s): ", paste(which(bad_mm), collapse = ", "),
         ".", call. = FALSE)
  }

  criteria <- as.character(x[[crit_col]])
  if (anyNA(criteria) || anyDuplicated(criteria)) {
    stop("Criteria names (column `", crit_col, "`) must be unique and not NA.",
         call. = FALSE)
  }

  non_num <- alt_cols[!vapply(x[alt_cols], is.numeric, logical(1))]
  if (length(non_num) > 0) {
    stop("Alternative column(s) must be numeric: ",
         paste0("`", non_num, "`", collapse = ", "), ".", call. = FALSE)
  }

  values <- as.matrix(x[alt_cols])
  if (anyNA(values)) {
    stop("The decision matrix has missing values (NA). ",
         "Fill or remove them before running ahpgaussian().", call. = FALSE)
  }
  if (any(!is.finite(values)) || any(values < 0)) {
    stop("Alternative values must be finite and non-negative.", call. = FALSE)
  }
  zero_min <- rowSums(values[min_max == "min", , drop = FALSE] == 0) > 0
  if (any(zero_min)) {
    stop("Criteria marked as \"min\" cannot contain zeros (1/0 is infinite): ",
         paste(criteria[min_max == "min"][zero_min], collapse = ", "), ".",
         call. = FALSE)
  }
  zero_sum <- rowSums(values) == 0
  if (any(zero_sum)) {
    stop("Every criterion needs at least one value above zero: ",
         paste(criteria[zero_sum], collapse = ", "), ".", call. = FALSE)
  }

  out <- data.frame(criteria = criteria, x[alt_cols],
                    min_max = min_max, check.names = FALSE,
                    stringsAsFactors = FALSE)
  out
}
