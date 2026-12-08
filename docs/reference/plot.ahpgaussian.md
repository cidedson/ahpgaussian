# Plot for ahpgaussian objects

Create a bar plot with the final scores and ranks of the alternatives
(ordered from best to worst) or with the criteria weights.

## Usage

``` r
# S3 method for class 'ahpgaussian'
plot(x, type = c("ranking", "weights"), ...)
```

## Arguments

- x:

  Object of class `ahpgaussian`.

- type:

  What to plot: `"ranking"` (default) for the alternatives' scores, or
  `"weights"` for the Gaussian weight of each criterion.

- ...:

  Additional arguments passed to ggplot2::geom_col.

## Value

A ggplot2 object.

## Examples

``` r
cp <- ahpgaussian(cellphones)
plot(cp)

plot(cp, type = "weights")
```
