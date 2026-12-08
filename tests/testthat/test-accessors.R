test_that("ahp_weights and ahp_ranking return plain data frames", {
  res <- ahpgaussian(cellphones)

  w <- ahp_weights(res)
  expect_s3_class(w, "data.frame")
  expect_named(w, c("criteria", "weight"))
  expect_equal(w$criteria[1], "Price")
  expect_false(is.unsorted(rev(w$weight)))
  expect_equal(sum(w$weight), 1)

  r <- ahp_ranking(res)
  expect_named(r, c("alternative", "score", "rank"))
  expect_equal(r$alternative, c("Xiaomi", "Samsung", "iPhone"))

  expect_error(ahp_weights(cellphones), "class 'ahpgaussian'")
})

test_that("plot can show the criteria weights", {
  p <- plot(ahpgaussian(cellphones), type = "weights")
  expect_s3_class(p, "ggplot")
  expect_equal(levels(p$data$criteria)[1], "Price")
  expect_error(plot(ahpgaussian(cellphones), type = "other"))
})
