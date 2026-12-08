# AHPGaussian 0.2.0

## New features

* `ahp_app()` opens an interactive Shiny app to run the method without code:
  examples, CSV upload (comma or semicolon, point or decimal comma), start
  from scratch, editable matrix, criteria to minimize, weights, ranking,
  charts, the R code that reproduces the result and CSV download. The app
  needs 'shiny', 'bslib' and 'DT', which are suggested, not required.
* `ahp_weights()` and `ahp_ranking()` return the criteria weights and the
  ranking as plain data frames.
* `print()` method for `ahpgaussian` objects, showing weights and ranking.
* `plot(x, type = "weights")` plots the criteria weights.

## Bug fixes and behavior changes

* `ahpgaussian()` now validates the decision matrix and stops with a clear
  message for invalid `min_max` values, `NA`, negative or non-numeric values,
  zeros in `"min"` criteria and duplicated criteria. These inputs used to run
  silently and return a wrong ranking.
* `min_max` is matched case-insensitively and found by name, and the criteria
  column no longer needs to be called `criteria`. Results for valid inputs are
  unchanged.
* `plot()` orders bars by rank, uses a viridis palette (works with more than
  12 alternatives) and drops the redundant legend.

## Other

* Dataset documentation moved to roxygen; `min_max` is now described as the
  direction of each criterion.
* New tests for published results, input validation and the app; GitHub
  Actions check on macOS, Windows and Ubuntu.

# AHPGaussian 0.1.3

* Improved documentation (README rewritten in English).
* Fixed S3 generic/method consistency for `ahpgaussian()` and
  `ahpgaussian.default()`.
* `plot.ahpgaussian()` uses ggplot2 instead of base R.
* Added a print method for `summary.ahpgaussian`.
* Removed non-ASCII characters from code and documentation.
* Internal cleanup (dplyr/tidyr pipelines, safer handling of inputs).

# AHPGaussian 0.1.2

* Added `plot.ahpgaussian()`.
* Added the `cellphones` dataset.

# AHPGaussian 0.1.1

* Added `summary.ahpgaussian()`.

# AHPGaussian 0.1

* First CRAN release.
