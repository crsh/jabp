to_reciprocal <- function(x) {
  ifelse(
    x >= 1
    , as.character(round(x))
    , paste0("1/", round(1/x))
  )
}

sbo_bound <- function(p) {
  1/(-exp(1) * p * log(p))
}

threepn <- function(x, n) {
  p <- (x >= 0 & x <= 0.1) * 3 * x + (x > 0.1 & x <= 0.5) * 
        4/3 * x^(2/3) + (x > 0.5 & x <= 1) * x^(1/4)
  p * sqrt(n)
}
