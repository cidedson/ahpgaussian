# Getting started with AHPGaussian

``` r

library(AHPGaussian)
```

## The idea in one paragraph

The classic Analytic Hierarchy Process (AHP) asks a decision maker to
compare every pair of criteria to get their weights. The AHP Gaussian
method, proposed by dos Santos, Costa and Gomes (2021), skips those
pairwise comparisons: the weight of each criterion comes from the data
itself. A criterion whose values vary a lot between the alternatives
helps to tell them apart, so it gets more weight; a criterion where all
alternatives are almost equal gets little weight. The spread is measured
by the Gaussian factor, the ratio between the standard deviation and the
mean of the normalized values (the coefficient of variation).

## 1. The decision matrix

The input is a data frame with one row per criterion:

- the first column holds the criteria names;
- each of the next columns is an alternative, with numeric values;
- a `min_max` column says whether the criterion is a benefit (`"max"`,
  the higher the better) or a cost (`"min"`, the lower the better).

``` r

cellphones
#>       criteria Xiaomi Samsung iPhone min_max
#> 1        Price   1500    1800   5000     min
#> 2       Camera     12      12     20     max
#> 3      Storage     64     128    128     max
#> 4 Battery Life     24      18     10     max
#> 5       Weight     94     120    117     min
```

Here, price and weight are costs (`"min"`); camera, storage and battery
life are benefits (`"max"`).

You can build your own matrix in the same way:

``` r

suppliers <- data.frame(
  criteria  = c("Price", "Quality", "Delivery days"),
  A         = c(100, 7, 10),
  B         = c(120, 9, 5),
  C         = c(90, 6, 12),
  min_max   = c("min", "max", "min")
)
```

## 2. Run the method

``` r

cp <- ahpgaussian(cellphones)
cp
#> AHP Gaussian: 5 criteria, 3 alternatives
#> 
#> Criteria weights (factor):
#>      criteria factor
#>         Price 0.2990
#>        Camera 0.1830
#>       Storage 0.2010
#>  Battery Life 0.2360
#>        Weight 0.0807
#> 
#> Ranking:
#>  variable punctuation rank
#>    Xiaomi       0.370    1
#>   Samsung       0.353    2
#>    iPhone       0.276    3
```

The two results you will use most:

``` r

ahp_weights(cp)
#>       criteria     weight
#> 1        Price 0.29902623
#> 2 Battery Life 0.23564768
#> 3      Storage 0.20144925
#> 4       Camera 0.18313568
#> 5       Weight 0.08074116
ahp_ranking(cp)
#>   alternative     score rank
#> 1      Xiaomi 0.3703783    1
#> 2     Samsung 0.3533537    2
#> 3      iPhone 0.2762680    3
```

``` r

plot(cp)
```

![](AHPGaussian_files/figure-html/unnamed-chunk-6-1.png)

``` r

plot(cp, type = "weights")
```

![](AHPGaussian_files/figure-html/unnamed-chunk-6-2.png)

## 3. What happens inside

The calculation has five steps, all visible in the object returned by
[`ahpgaussian()`](https://cidedson.github.io/ahpgaussian/reference/ahpgaussian.md):

1.  **Costs become benefits.** Values of `"min"` criteria are replaced
    by their reciprocal (`1 / x`), so that higher is always better.
2.  **Normalization.** Each criterion is divided by its sum, so the
    values of the alternatives add up to 1 within each criterion.
3.  **Gaussian factor.** For each criterion, the factor is
    `sd(normalized) / mean(normalized)`.
4.  **Weights.** The factors are divided by their sum, so the weights
    add up to 1.
5.  **Score.** The score of each alternative is the weighted sum of its
    normalized values. The highest score ranks first.

`table1` holds the long table with every intermediate value:

``` r

head(as.data.frame(cp$table1), 6)
#>   criteria min_max variable        value          sum      norm      mean
#> 1    Price     min   Xiaomi 6.666667e-04  0.001422222 0.4687500 0.3333333
#> 2    Price     min  Samsung 5.555556e-04  0.001422222 0.3906250 0.3333333
#> 3    Price     min   iPhone 2.000000e-04  0.001422222 0.1406250 0.3333333
#> 4   Camera     max   Xiaomi 1.200000e+01 44.000000000 0.2727273 0.3333333
#> 5   Camera     max  Samsung 1.200000e+01 44.000000000 0.2727273 0.3333333
#> 6   Camera     max   iPhone 2.000000e+01 44.000000000 0.4545455 0.3333333
#>          sd    factor
#> 1 0.1714009 0.5142026
#> 2 0.1714009 0.5142026
#> 3 0.1714009 0.5142026
#> 4 0.1049728 0.3149183
#> 5 0.1049728 0.3149183
#> 6 0.1049728 0.3149183
```

In `cellphones`, price varies the most between the phones (from 1,500 to
5,000), so it gets the largest weight. Weight varies the least (94 to
120 grams), so it matters least.

## 4. A real case: warships

The `warships` data reproduces the case study of dos Santos et
al. (2021), the choice of a new corvette for the Brazilian Navy.

``` r

ws <- ahpgaussian(warships)
ahp_weights(ws)
#>            criteria     weight
#> 1    Primary Cannon 0.27753880
#> 2      AAW Missiles 0.24832419
#> 3    Fuel Endurance 0.12860489
#> 4     Action Radius 0.12638026
#> 5  Secondary Cannon 0.09932968
#> 6 Construction Time 0.04966484
#> 7          Autonomy 0.04779001
#> 8   Life Cycle Cost 0.01120671
#> 9      Initial Cost 0.01116064
ahp_ranking(ws)
#>   alternative     score rank
#> 1     model_3 0.5143176    1
#> 2     model_2 0.3392280    2
#> 3     model_1 0.1464544    3
plot(ws)
```

![](AHPGaussian_files/figure-html/unnamed-chunk-8-1.png)

## 5. Input checks

[`ahpgaussian()`](https://cidedson.github.io/ahpgaussian/reference/ahpgaussian.md)
stops with a clear message when the matrix cannot give a reliable
result, instead of returning a wrong ranking:

``` r

bad <- cellphones
bad$min_max[1] <- "minimum"
ahpgaussian(bad)
#> Error:
#> ! Column `min_max` must contain only "min" or "max". Invalid value(s) in row(s): 1.

bad <- cellphones
bad$Xiaomi[1] <- 0   # 1/0 is infinite for a "min" criterion
ahpgaussian(bad)
#> Error:
#> ! Criteria marked as "min" cannot contain zeros (1/0 is infinite): Price.
```

Upper case is fine: `"MIN"` and `"Max"` are read as `"min"` and `"max"`.

## 6. Without code: the app

[`ahp_app()`](https://cidedson.github.io/ahpgaussian/reference/ahp_app.md)
opens a Shiny app where you can load an example, upload a CSV (comma or
semicolon, point or decimal comma) or start from scratch, edit the
matrix, tick the criteria to minimize and see the weights, ranking and
charts update instantly. The “R code” tab shows the code that reproduces
the result.

``` r

install.packages(c("shiny", "bslib", "DT"))
ahp_app()
ahp_app(warships)
```

## Reference

dos Santos, M., Costa, I. P. de A., & Gomes, C. F. S. (2021).
Multicriteria decision-making in the selection of warships: a new
approach to the AHP method. *International Journal of the Analytic
Hierarchy Process*, 13(1). <https://doi.org/10.13033/ijahp.v13i1.833>
