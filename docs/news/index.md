# Changelog

## AHPGaussian 0.2.0

### New features

- [`ahp_app()`](https://cidedson.github.io/ahpgaussian/reference/ahp_app.md)
  opens an interactive Shiny app to run the method without code:
  examples, CSV upload (comma or semicolon, point or decimal comma),
  start from scratch, editable matrix, criteria to minimize, weights,
  ranking, charts, the R code that reproduces the result and CSV
  download. The app needs ‘shiny’, ‘bslib’ and ‘DT’, which are
  suggested, not required.
- [`ahp_weights()`](https://cidedson.github.io/ahpgaussian/reference/ahp_results.md)
  and
  [`ahp_ranking()`](https://cidedson.github.io/ahpgaussian/reference/ahp_results.md)
  return the criteria weights and the ranking as plain data frames.
- [`print()`](https://rdrr.io/r/base/print.html) method for
  `ahpgaussian` objects, showing weights and ranking.
- `plot(x, type = "weights")` plots the criteria weights.

### Bug fixes and behavior changes

- [`ahpgaussian()`](https://cidedson.github.io/ahpgaussian/reference/ahpgaussian.md)
  now validates the decision matrix and stops with a clear message for
  invalid `min_max` values, `NA`, negative or non-numeric values, zeros
  in `"min"` criteria and duplicated criteria. These inputs used to run
  silently and return a wrong ranking.
- `min_max` is matched case-insensitively and found by name, and the
  criteria column no longer needs to be called `criteria`. Results for
  valid inputs are unchanged.
- [`plot()`](https://rdrr.io/r/graphics/plot.default.html) orders bars
  by rank, uses a viridis palette (works with more than 12 alternatives)
  and drops the redundant legend.

### Other

- Dataset documentation moved to roxygen; `min_max` is now described as
  the direction of each criterion.
- New tests for published results, input validation and the app; GitHub
  Actions check on macOS, Windows and Ubuntu.

## AHPGaussian 0.1.3

CRAN release: 2025-09-15

- Improved documentation (README rewritten in English).
- Fixed S3 generic/method consistency for
  [`ahpgaussian()`](https://cidedson.github.io/ahpgaussian/reference/ahpgaussian.md)
  and
  [`ahpgaussian.default()`](https://cidedson.github.io/ahpgaussian/reference/ahpgaussian.default.md).
- [`plot.ahpgaussian()`](https://cidedson.github.io/ahpgaussian/reference/plot.ahpgaussian.md)
  uses ggplot2 instead of base R.
- Added a print method for `summary.ahpgaussian`.
- Removed non-ASCII characters from code and documentation.
- Internal cleanup (dplyr/tidyr pipelines, safer handling of inputs).

## AHPGaussian 0.1.2

- Added
  [`plot.ahpgaussian()`](https://cidedson.github.io/ahpgaussian/reference/plot.ahpgaussian.md).
- Added the `cellphones` dataset.

## AHPGaussian 0.1.1

CRAN release: 2023-06-14

- Added
  [`summary.ahpgaussian()`](https://cidedson.github.io/ahpgaussian/reference/summary.ahpgaussian.md).

## AHPGaussian 0.1

CRAN release: 2023-06-14

- First CRAN release.
