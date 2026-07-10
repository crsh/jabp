ess <- function (n1, n2 = NULL) {
  if (is.null(n2)) n2 <- 0
  os <- n2 == 0
  n1 * (n2 + os)/((n1 + n2) - (n1 + n2 - 1) * os)
}
