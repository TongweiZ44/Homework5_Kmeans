library(testthat)

test_that("compute_kmeans returns correct structure and lengths", {
  test_data <- iris[, 1:2]
  k <- 3
  result <- comp_km(test_data, centers = k)

  # Check if it returns a kmeans object
  expect_s3_class(result, "kmeans")

  # Check if the assigned clusters matches the number of rows
  expect_equal(length(result$cluster), nrow(test_data))

  # Check if the number of centers matches the requested k
  expect_equal(nrow(result$centers), k)
})
