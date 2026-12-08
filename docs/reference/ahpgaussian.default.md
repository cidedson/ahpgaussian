# Default method for ahpgaussian

Apply the AHP-Gaussian method to a data frame.

## Usage

``` r
# Default S3 method
ahpgaussian(x)
```

## Arguments

- x:

  A data frame (decision matrix). The first column holds the criteria
  names, the following numeric columns hold the alternatives and a
  column named `min_max` (or, if absent, the last column) says whether
  each criterion should be maximized (`"max"`, benefit) or minimized
  (`"min"`, cost). Values must be non-negative, without `NA`, and
  criteria marked `"min"` cannot contain zeros.

## Value

An object of class `ahpgaussian`, a list with:

- `table1`: long table with the normalized values by criterion;

- `table2`: Gaussian weight (`factor`) of each criterion;

- `table3`: final score (`punctuation`) and `rank` of each alternative.

## Examples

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
cp$table3
#> # A tibble: 3 × 3
#>   variable punctuation  rank
#>   <chr>          <dbl> <int>
#> 1 Xiaomi         0.370     1
#> 2 Samsung        0.353     2
#> 3 iPhone         0.276     3
```
