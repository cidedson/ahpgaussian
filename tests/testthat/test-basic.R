test_that("ahpgaussian runs with the warships dataset", {
  res <- ahpgaussian(warships)

  # Classes and tables
  expect_s3_class(res, "ahpgaussian")
  expect_true(all(c("table1", "table2", "table3") %in% names(res)))

  # Table 3 has the expected columns
  expect_true(all(c("variable", "punctuation", "rank") %in% names(res$table3)))

  # Summary returns the right class
  s <- summary(res)
  expect_s3_class(s, "summary.ahpgaussian")

  # Plot does not fail
  expect_error(plot(res), NA)
})
