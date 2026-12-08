# Print method for ahpgaussian objects

Show the criteria weights and the final ranking of an AHP Gaussian
analysis in a compact form.

## Usage

``` r
# S3 method for class 'ahpgaussian'
print(x, digits = 3, ...)
```

## Arguments

- x:

  Object of class `ahpgaussian`.

- digits:

  Number of significant digits to print.

- ...:

  Additional arguments (ignored).

## Value

`x`, invisibly.

## Examples

``` r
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
