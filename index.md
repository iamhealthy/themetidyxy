# themetidyxy

The goal of `themetidyxy` is to add X and/or Y axis(es) grid lines to
the default function
[`tidyplots::theme_tidyplot()`](https://jbengler.github.io/tidyplots/reference/theme_tidyplot.html).

## Installation

You can install the development version of themetidyxy from
[GitHub](https://github.com/) with:

``` r

# install.packages("pak")
pak::pak("iamhealthy/themetidyxy")
```

## Example

``` r

library(tidyplots)
#> tidyplots 0.4.0.9000
#> In publications, please cite: https://doi.org/10.1002/imt2.70018
library(themetidyxy)

p0 <- study |> 
  tidyplot(x = treatment, y = score, color = treatment) |> 
  add_data_points_beeswarm(white_border = TRUE) |> 
  add_title(title = "theme_tidyplot (default)")
p0
```

![](reference/figures/README-example-1.png)

``` r


p0 |> 
  adjust_title(title = "grid lines of x axis") |> 
  theme_tidyplot_x()
```

![](reference/figures/README-example-2.png)

``` r


p0 |> 
  adjust_title(title = "grid lines of y axis") |> 
  theme_tidyplot_y()
```

![](reference/figures/README-example-3.png)

``` r


p0 |> 
  adjust_title(title = "grid lines of x and y axises") |> 
  theme_tidyplot_xy()
```

![](reference/figures/README-example-4.png)
