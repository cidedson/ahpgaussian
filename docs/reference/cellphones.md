# Cellphones decision matrix

An example decision matrix comparing three cellphone models.

## Usage

``` r
cellphones
```

## Format

A data frame with 5 rows (criteria) and 5 columns:

- criteria:

  Criterion name (Price, Camera, Storage, Battery Life, Weight).

- Xiaomi, Samsung, iPhone:

  Value of each criterion for each model.

- min_max:

  Direction of each criterion: `"max"` (the higher the better) or
  `"min"` (the lower the better).

## Examples

``` r
cellphones
#>       criteria Xiaomi Samsung iPhone min_max
#> 1        Price   1500    1800   5000     min
#> 2       Camera     12      12     20     max
#> 3      Storage     64     128    128     max
#> 4 Battery Life     24      18     10     max
#> 5       Weight     94     120    117     min
ahpgaussian(cellphones)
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
