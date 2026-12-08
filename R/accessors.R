#' Get the criteria weights or the ranking from an ahpgaussian object
#'
#' Small helpers that return the two results most people need, as plain
#' data frames, without having to remember `table2` and `table3`.
#'
#' @param x Object of class `ahpgaussian`.
#'
#' @return
#' * `ahp_weights()`: data frame with `criteria` and `weight` (sums to 1),
#'   sorted from the most to the least important criterion.
#' * `ahp_ranking()`: data frame with `alternative`, `score` and `rank`.
#' @examples
#' cp <- ahpgaussian(cellphones)
#' ahp_weights(cp)
#' ahp_ranking(cp)
#' @name ahp_results
NULL

#' @rdname ahp_results
#' @export
ahp_weights <- function(x) {
  check_ahpgaussian(x)
  out <- data.frame(
    criteria = x$table2$criteria,
    weight = x$table2$factor,
    stringsAsFactors = FALSE
  )
  out <- out[order(out$weight, decreasing = TRUE), , drop = FALSE]
  rownames(out) <- NULL
  out
}

#' @rdname ahp_results
#' @export
ahp_ranking <- function(x) {
  check_ahpgaussian(x)
  out <- data.frame(
    alternative = x$table3$variable,
    score = x$table3$punctuation,
    rank = x$table3$rank,
    stringsAsFactors = FALSE
  )
  rownames(out) <- NULL
  out
}

check_ahpgaussian <- function(x) {
  if (!inherits(x, "ahpgaussian")) {
    stop("`x` must be an object of class 'ahpgaussian' ",
         "(the result of ahpgaussian()).", call. = FALSE)
  }
  invisible(x)
}
