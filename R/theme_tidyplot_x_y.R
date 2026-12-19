#' Add grid lines of X axis for `tidyplots::theme_tidyplot()`, which is the default of `tidyplots`.
#'
#' @param plot A `tidyplot` generated with the function `tidyplots::tidyplot()`.
#' @param color Color of the grid lines of X axis.
#'
#' @returns With grid lines of X axis added to `tidyplots::theme_tidyplot()`, which is the default of `tidyplots`.
#'
#' @export
#' @examples
#' library(tidyplots)
#'
#' p0 <- study |>
#'   tidyplot(x = treatment, y = score, color = treatment) |>
#'   add_data_points_beeswarm() |> 
#'   add_title(title = "theme_tidyplot (default)")
#' p0
#' 
#' p0 |> 
#'   adjust_title(title = "grid lines of x axis") |> 
#'   theme_tidyplot_x()
theme_tidyplot_x <- function(plot, color = "#dddddd") {
  plot |>
    tidyplots::adjust_theme_details(
      panel.grid.major.x = ggplot2::element_line(
        color = color,
        linewidth = 0.15
      )
    )
}

#' Add grid lines of Y axis for `tidyplots::theme_tidyplot()`, which is the default of `tidyplots`.
#'
#' @param plot A `tidyplot` generated with the function `tidyplots::tidyplot()`.
#' @param color Color of the grid lines of Y axis.
#'
#' @returns With grid lines of Y axis added to `tidyplots::theme_tidyplot()`, which is the default of `tidyplots`.
#'
#' @export
#' @examples
#' library(tidyplots)
#'
#' p0 <- study |>
#'   tidyplot(x = treatment, y = score, color = treatment) |>
#'   add_data_points_beeswarm() |>
#'   add_title(title = "theme_tidyplot (default)")
#' p0
#' 
#' p0 |> 
#'   adjust_title(title = "grid lines of y axis") |> 
#'   theme_tidyplot_y()
theme_tidyplot_y <- function(plot, color = "#dddddd") {
  plot |>
    tidyplots::adjust_theme_details(
      panel.grid.major.y = ggplot2::element_line(
        color = "#dddddd",
        linewidth = 0.15
      )
    )
}

#' Add grid lines of X and Y axises for `tidyplots::theme_tidyplot()`, which is the default of `tidyplots`.
#'
#' @param plot A `tidyplot` generated with the function `tidyplots::tidyplot()`.
#' @param color Color of the grid lines of X and Y axises.
#'
#' @returns With grid lines of X and Y axises added to `tidyplots::theme_tidyplot()`, which is the default of `tidyplots`.
#'
#' @export
#' @examples
#' library(tidyplots)
#' 
#' p0 <- study |>
#'   tidyplot(x = treatment, y = score, color = treatment) |>
#'   add_data_points_beeswarm() |>
#'   add_title(title = "theme_tidyplot (default)")
#' p0
#' 
#' p0 |> 
#'   adjust_title(title = "grid lines of x and y axises") |> 
#'   theme_tidyplot_xy()
theme_tidyplot_xy <- function(plot, color = "#dddddd") {
  plot |>
    tidyplots::adjust_theme_details(
      panel.grid.major = ggplot2::element_line(
        color = "#dddddd",
        linewidth = 0.15
      )
    )
}