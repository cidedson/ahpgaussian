test_that("invalid inputs give clear errors instead of wrong rankings", {
  d <- cellphones

  expect_error(ahpgaussian(as.matrix(d)), "must be a data.frame")

  typo <- d
  typo$min_max[1] <- "minimum"
  expect_error(ahpgaussian(typo), "only \"min\" or \"max\"")

  with_na <- d
  with_na$Xiaomi[2] <- NA
  expect_error(ahpgaussian(with_na), "missing values")

  zero_min <- d
  zero_min$Xiaomi[1] <- 0
  expect_error(ahpgaussian(zero_min), "cannot contain zeros")

  negative <- d
  negative$Samsung[3] <- -1
  expect_error(ahpgaussian(negative), "non-negative")

  text <- d
  text$iPhone <- as.character(text$iPhone)
  expect_error(ahpgaussian(text), "must be numeric")

  dup <- d
  dup$criteria[2] <- dup$criteria[1]
  expect_error(ahpgaussian(dup), "unique")

  expect_error(ahpgaussian(d[, c("criteria", "Xiaomi", "min_max")]), "at least 4")
})

test_that("zeros are allowed in max criteria (warships)", {
  expect_s3_class(ahpgaussian(warships), "ahpgaussian")
})
