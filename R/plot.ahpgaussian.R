#' @title Plot for ahpgaussian objects
#' @description Create a bar plot with the final scores and ranks of the
#'   alternatives (ordered from best to worst) or with the criteria weights.
#'
#' @param x Object of class `ahpgaussian`.
#' @param type What to plot: `"ranking"` (default) for the alternatives'
#'   scores, or `"weights"` for the Gaussian weight of each criterion.
#' @param ... Additional arguments passed to ggplot2::geom_col.
#'
#' @return A ggplot2 object.
#' @examples
#' cp <- ahpgaussian(cellphones)
#' plot(cp)
#' plot(cp, type = "weights")
#' @export
#' @importFrom ggplot2 ggplot aes geom_col geom_text scale_fill_viridis_d theme_minimal labs
plot.ahpgaussian <- function(x, type = c("ranking", "weights"), ...) {
  if (!inherits(x, "ahpgaussian")) {
    stop("This function should only be used with objects of class 'ahpgaussian'.")
  }
  type <- match.arg(type)

  if (type == "weights") {
    df <- ahp_weights(x)
    df$criteria <- factor(df$criteria, levels = df$criteria)
    df$label <- sprintf("%.1f%%", 100 * df$weight)

    return(
      ggplot2::ggplot(df, ggplot2::aes(x = criteria, y = weight, fill = criteria)) +
        ggplot2::geom_col(show.legend = FALSE, ...) +
        ggplot2::geom_text(ggplot2::aes(label = label), vjust = -0.5) +
        ggplot2::scale_fill_viridis_d() +
        ggplot2::scale_y_continuous(expand = ggplot2::expansion(mult = c(0, 0.12))) +
        ggplot2::labs(x = "Criterion", y = "Weight (factor)") +
        ggplot2::theme_minimal()
    )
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
    ggplot2::scale_y_continuous(expand = ggplot2::expansion(mult = c(0, 0.12))) +
    ggplot2::labs(x = "Alternative", y = "Score (punctuation)") +
    ggplot2::theme_minimal()
}
