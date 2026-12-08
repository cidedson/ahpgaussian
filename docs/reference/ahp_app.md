# Interactive AHP Gaussian app (Shiny)

Opens a point-and-click app to run the AHP Gaussian method without
writing code: load an example, upload a CSV or start from scratch, edit
the decision matrix, tick which criteria should be minimized (costs),
and see the criteria weights, the ranking and the charts update
instantly. The app also shows the R code that reproduces the result and
lets you download it.

## Usage

``` r
ahp_app(data = NULL, launch.browser = interactive(), ...)
```

## Arguments

- data:

  Optional decision matrix (same format as
  [`ahpgaussian()`](https://cidedson.github.io/ahpgaussian/reference/ahpgaussian.md))
  to open the app with. If `NULL`, the app starts with the `cellphones`
  example.

- launch.browser:

  Open the app in the browser? Defaults to
  [`interactive()`](https://rdrr.io/r/base/interactive.html).

- ...:

  Other arguments passed to
  [`shiny::runApp()`](https://rdrr.io/pkg/shiny/man/runApp.html), such
  as `port`.

## Value

Called for its side effect (runs the app). Returns the value returned by
[`shiny::runApp()`](https://rdrr.io/pkg/shiny/man/runApp.html) when the
app is closed.

## Details

The app needs the packages shiny, bslib and DT, which are suggested (not
required) by AHPGaussian.

## Examples

``` r
if (interactive()) {
  ahp_app()
  ahp_app(warships)
}
```
