if (Sys.getenv("CI") == "true") {
  testthat::skip("Skipping vdiffr tests on CI")
}

test_that("theme_tidyplot_x_y", {
  tidyplots::study |>
    tidyplots::tidyplot(x = treatment, y = score, color = treatment) |>
    tidyplots::add_data_points_beeswarm() |>
    theme_tidyplot_x() |>
    vdiffr::expect_doppelganger("theme_tidyplot_x", fig = _)

  tidyplots::study |>
    tidyplots::tidyplot(x = treatment, y = score, color = treatment) |>
    tidyplots::add_data_points_beeswarm() |>
    theme_tidyplot_y() |>
    vdiffr::expect_doppelganger("theme_tidyplot_y", fig = _)

  tidyplots::study |>
    tidyplots::tidyplot(x = treatment, y = score, color = treatment) |>
    tidyplots::add_data_points_beeswarm() |>
    theme_tidyplot_xy() |>
    vdiffr::expect_doppelganger("theme_tidyplot_xy", fig = _)
})
