# AHPGaussian

<!-- badges: start -->
[![CRAN status](https://www.r-pkg.org/badges/version/AHPGaussian)](https://CRAN.R-project.org/package=AHPGaussian)
[![R-CMD-check](https://github.com/cidedson/ahpgaussian/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/cidedson/ahpgaussian/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

Rank alternatives against several criteria with the **AHP Gaussian** method,
a variation of the Analytic Hierarchy Process proposed by
[dos Santos et al. (2021)](https://doi.org/10.13033/ijahp.v13i1.833).
Instead of asking you to compare every pair of criteria, it derives the
weights from the data: criteria that vary more between the alternatives
weigh more.

## Installation

``` r
# From CRAN
install.packages("AHPGaussian")

# Development version from GitHub
# install.packages("remotes")
remotes::install_github("cidedson/ahpgaussian")
```

## Example

One row per criterion, one column per alternative, and a `min_max` column
saying whether higher (`"max"`) or lower (`"min"`) is better:

``` r
library(AHPGaussian)

cellphones
#>       criteria Xiaomi Samsung iPhone min_max
#> 1        Price   1500    1800   5000     min
#> 2       Camera     12      12     20     max
#> 3      Storage     64     128    128     max
#> 4 Battery Life     24      18     10     max
#> 5       Weight     94     120    117     min

cp <- ahpgaussian(cellphones)

ahp_ranking(cp)
#>   alternative     score rank
#> 1      Xiaomi 0.3703783    1
#> 2     Samsung 0.3533537    2
#> 3      iPhone 0.2762680    3

ahp_weights(cp)
#>       criteria     weight
#> 1        Price 0.29902623
#> 2 Battery Life 0.23564768
#> 3      Storage 0.20144925
#> 4       Camera 0.18313568
#> 5       Weight 0.08074116
```

``` r
plot(cp)                    # ranking
plot(cp, type = "weights")  # criteria weights
```

<img src="man/figures/README-ranking.png" width="48%" /> <img src="man/figures/README-weights.png" width="48%" />

Invalid inputs (an unknown `min_max` value, `NA`, zeros in a `"min"`
criterion...) stop with a clear message instead of returning a wrong
ranking.

## Interactive app

Prefer clicking? `ahp_app()` opens a Shiny app where you load an example,
upload a CSV or start from scratch, edit the matrix, tick the criteria to
minimize and see weights, ranking and charts update instantly. The "R code"
tab gives you the code that reproduces the result.

``` r
install.packages(c("shiny", "bslib", "DT"))
ahp_app()
```

## Learn more

* [Getting started](https://cidedson.github.io/ahpgaussian/articles/AHPGaussian.html):
  step-by-step guide with the `cellphones` and `warships` examples and how the
  method works.
* [Reference](https://cidedson.github.io/ahpgaussian/reference/): all
  functions and datasets.

## Citation

The AHP Gaussian method was created by Marcos dos Santos. If you use it,
please cite:

dos Santos, M., Costa, I. P. de A., & Gomes, C. F. S. (2021).
Multicriteria decision-making in the selection of warships: a new approach to
the AHP method. *International Journal of the Analytic Hierarchy Process*,
13(1). <https://doi.org/10.13033/ijahp.v13i1.833>

Run `citation("AHPGaussian")` for the package citation as well.
