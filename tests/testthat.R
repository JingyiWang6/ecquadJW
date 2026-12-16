library(testthat); library(ecquadJW); test_check("ecquadJW")

test_that("Imported CSV files have 30 rows and distinct x values", {
  paper <- read.csv(system.file("extdata", "typed.csv",
                                package = "ecquadJW"))
  ai <- read.csv(system.file("extdata", "ai.csv",
                             package = "ecquadJW"))
  
  expect_equal(nrow(paper), 30)
  expect_equal(length(unique(paper$x)), 30)
  
  expect_equal(nrow(ai), 30)
  expect_equal(length(unique(ai$x)), 30)
})
