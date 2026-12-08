# Get the criteria weights or the ranking from an ahpgaussian object

Small helpers that return the two results most people need, as plain
data frames, without having to remember `table2` and `table3`.

## Usage

``` r
ahp_weights(x)

ahp_ranking(x)
```

## Arguments

- x:

  Object of class `ahpgaussian`.

## Value

- `ahp_weights()`: data frame with `criteria` and `weight` (sums to 1),
  sorted from the most to the least important criterion.

- `ahp_ranking()`: data frame with `alternative`, `score` and `rank`.

## Examples

``` r
cp <- ahpgaussian(cellphones)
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
