#' @title Print method for ahpgaussian objects
#' @description Show the criteria weights and the final ranking of an AHP
#'   Gaussian analysis in a compact form.
#'
#' @param x Object of class `ahpgaussian`.
#' @param digits Number of significant digits to print.
#' @param ... Additional arguments (ignored).
#'
#' @return `x`, invisibly.
#' @examples
#' ahpgaussian(cellphones)
#' @export
print.ahpgaussian <- function(x, digits = 3, ...) {
  weights <- as.data.frame(x$table2)
  ranking <- as.data.frame(x$table3)
  weights$factor <- signif(weights$factor, digits)
  ranking$punctuation <- signif(ranking$punctuation, digits)

  cat("AHP Gaussian:", nrow(weights), "criteria,", nrow(ranking),
      "alternatives\n\n")
  cat("Criteria weights (factor):\n")
  print(weights, row.names = FALSE)
  cat("\nRanking:\n")
  print(ranking, row.names = FALSE)
  invisible(x)
}
