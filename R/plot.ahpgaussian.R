#' @title Plot for ahpgaussian objects
#' @description Create a bar plot with the scores and ranks from an AHP
#'   Gaussian analysis. Bars are ordered from best to worst alternative.
#'
#' @param x Object of class `ahpgaussian`.
#' @param ... Additional arguments passed to ggplot2::geom_col.
#'
#' @return A ggplot2 object.
#' @examples
#' plot(ahpgaussian(cellphones))
#' @export
#' @importFrom ggplot2 ggplot aes geom_col geom_text scale_fill_viridis_d theme_minimal labs
plot.ahpgaussian <- function(x, ...) {
  if (!inherits(x, "ahpgaussian")) {
    stop("This function should only be used with objects of class 'ahpgaussian'.")
  }

  df <- x$table3
  if (!all(c("variable", "punctuation", "rank") %in% names(df))) {
    stop("Invalid ahpgaussian object: missing columns in table3.")
  }

  # Order bars by rank (best first) instead of alphabetically
  df$variable <- factor(df$variable, levels = df$variable[order(df$rank)])

  ggplot2::ggplot(df, ggplot2::aes(x = variable, y = punctuation, fill = variable)) +
    ggplot2::geom_col(show.legend = FALSE, ...) +
    ggplot2::geom_text(ggplot2::aes(label = rank), vjust = -0.5) +
    ggplot2::scale_fill_viridis_d() +
    ggplot2::labs(x = "Alternative", y = "Score (punctuation)") +
    ggplot2::theme_minimal()
}
