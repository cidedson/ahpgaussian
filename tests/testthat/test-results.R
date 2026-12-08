test_that("cellphones gives the published weights and ranking", {
  res <- ahpgaussian(cellphones)

  weights <- setNames(res$table2$factor, res$table2$criteria)
  expect_equal(sum(weights), 1)
  expect_equal(
    unname(weights[c("Price", "Camera", "Storage", "Battery Life", "Weight")]),
    c(0.2990, 0.1831, 0.2014, 0.2356, 0.0807),
    tolerance = 1e-3
  )

  expect_equal(res$table3$variable, c("Xiaomi", "Samsung", "iPhone"))
  expect_equal(res$table3$punctuation, c(0.370, 0.353, 0.276), tolerance = 1e-2)
  expect_equal(sum(res$table3$punctuation), 1)
  expect_equal(res$table3$rank, 1:3)
})

test_that("criteria column can have any name and min_max any position", {
  ref <- ahpgaussian(cellphones)$table3

  renamed <- cellphones
  names(renamed)[1] <- "criterio"
  expect_equal(ahpgaussian(renamed)$table3, ref)

  moved <- cellphones[, c("criteria", "min_max", "Xiaomi", "Samsung", "iPhone")]
  expect_equal(ahpgaussian(moved)$table3, ref)

  upper <- cellphones
  upper$min_max <- toupper(upper$min_max)
  expect_equal(ahpgaussian(upper)$table3, ref)
})

test_that("print shows weights and ranking", {
  expect_output(print(ahpgaussian(cellphones)), "Ranking")
  expect_invisible(print(ahpgaussian(cellphones)))
})

test_that("plot orders bars by rank and works with many alternatives", {
  p <- plot(ahpgaussian(cellphones))
  expect_s3_class(p, "ggplot")
  expect_equal(levels(p$data$variable), c("Xiaomi", "Samsung", "iPhone"))

  set.seed(1)
  many <- data.frame(
    criteria = c("a", "b", "c"),
    as.data.frame(matrix(runif(45, 1, 10), nrow = 3)),
    min_max = c("max", "min", "max")
  )
  expect_warning(ggplot2::ggplot_build(plot(ahpgaussian(many))), NA)
})
