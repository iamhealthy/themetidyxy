# Add grid lines of X and Y axises for `tidyplots::theme_tidyplot()`, which is the default of `tidyplots`.

Add grid lines of X and Y axises for
[`tidyplots::theme_tidyplot()`](https://jbengler.github.io/tidyplots/reference/theme_tidyplot.html),
which is the default of `tidyplots`.

## Usage

``` r
theme_tidyplot_xy(plot, color = "#dddddd")
```

## Arguments

- plot:

  A `tidyplot` generated with the function
  [`tidyplots::tidyplot()`](https://jbengler.github.io/tidyplots/reference/tidyplot.html).

- color:

  Color of the grid lines of X and Y axises.

## Value

With grid lines of X and Y axises added to
[`tidyplots::theme_tidyplot()`](https://jbengler.github.io/tidyplots/reference/theme_tidyplot.html),
which is the default of `tidyplots`.

## Examples

``` r
library(tidyplots)

p0 <- study |>
  tidyplot(x = treatment, y = score, color = treatment) |>
  add_data_points_beeswarm() |>
  add_title(title = "theme_tidyplot (default)")
p0


p0 |> 
  adjust_title(title = "grid lines of x and y axises") |> 
  theme_tidyplot_xy()
```
