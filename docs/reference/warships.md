# Warships decision matrix

Decision matrix used by dos Santos et al. (2021) to choose a new warship
for the Brazilian Navy. The first column lists the criteria, the next
three columns are the alternatives and the last column says whether each
criterion should be maximized or minimized.

## Usage

``` r
warships
```

## Format

A data frame with 9 rows (criteria) and 5 columns:

- criteria:

  Criterion name.

- model_1:

  Replicate the current Corvette Barroso.

- model_2:

  Build a slightly modernized ship (2,600 ton corvette).

- model_3:

  Build a model with more significant modernizations (3,000 ton
  corvette).

- min_max:

  Direction of each criterion: `"max"` (the higher the better) or
  `"min"` (the lower the better).

## References

dos Santos, M, Costa, I. P. de A., & Gomes, C. F. S. (2021)
Multicriteria decision-making in the selection of warships: a new
approach to the ahp method. *International Journal of the Analytic
Hierarchy Process*, 13(1).
[doi:10.13033/ijahp.v13i1.833](https://doi.org/10.13033/ijahp.v13i1.833)

## Examples

``` r
warships
#>            criteria model_1 model_2 model_3 min_max
#> 1     Action Radius    4000    9330   10660     max
#> 2    Fuel Endurance      11      26      30     max
#> 3          Autonomy      30      25      35     max
#> 4    Primary Cannon      25      25     120     max
#> 5  Secondary Cannon       1       2       2     max
#> 6      AAW Missiles       0       1       1     max
#> 7      Initial Cost     290     310     310     min
#> 8   Life Cycle Cost     592     633     633     min
#> 9 Construction Time       6       8       8     min
ahpgaussian(warships)
#> AHP Gaussian: 9 criteria, 3 alternatives
#> 
#> Criteria weights (factor):
#>           criteria factor
#>      Action Radius 0.1260
#>     Fuel Endurance 0.1290
#>           Autonomy 0.0478
#>     Primary Cannon 0.2780
#>   Secondary Cannon 0.0993
#>       AAW Missiles 0.2480
#>       Initial Cost 0.0112
#>    Life Cycle Cost 0.0112
#>  Construction Time 0.0497
#> 
#> Ranking:
#>  variable punctuation rank
#>   model_3       0.514    1
#>   model_2       0.339    2
#>   model_1       0.146    3
```
