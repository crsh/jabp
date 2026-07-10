jab01 <- function (p = NULL, z = NULL, w = NULL, ...) {
  if (!is.null(p)) {
    assertthat::assert_that(is.numeric(p))
    w <- stats::qchisq(1 - p, df = 1)
  } else if (!is.null(z)) {
    assertthat::assert_that(is.numeric(z))
    w <- z^2
  } else if (!is.null(w)) {
    assertthat::assert_that(is.numeric(w))
  } else {
    stop("Either `p`, `z`, or `w` must be specified.")
  }
  .jab01_w(w = w, ...)
}

.jab01_w <- function (w, g, se) {
  assertthat::assert_that(is.numeric(w))
  assertthat::assert_that(is.numeric(g))
  assertthat::assert_that(is.numeric(se))

  exp(-0.5 * w) / (sqrt(2 * pi) * g * se)
}


cnorm <- \(x, sigma) {
  (x^2 - sigma^2)/(exp(x^2/(2 * sigma^2)) * sqrt(2 * pi) * sigma^5)
}

clogis <- \(x, sigma) {
  (exp(x/sigma) * (1 - 4 * exp(x/sigma) + exp((2 * x)/sigma)))/((1 + exp(x/sigma))^4 * sigma^3)
}

ccauchy <- \(x, scale) {
  (-2 * scale * (-3 * x^2 + scale^2))/(pi * (x^2 + scale^2)^3)
}

g_small_sample <- \(se, ...) {
  max(se^2 / 2 * ccauchy(...), 0)
}

analytic_bf <- function(mle, n, prior_mean = 0, prior_sd = 1) {
  se <- 1 / sqrt(n)
  w <- (mle / se)^2

  # Berger & Delampady (1987) formula for the Bayes factor (Equation 6)
  x <- ( sqrt(se^2 + prior_sd^2) / se ) *
    exp( -0.5 * ( w - (mle - prior_mean)^2 / (se^2 + prior_sd^2)) )

  x
}

uip_jab <- function(mle, n) {
  z <- mle * sqrt(n)
  x <- (sqrt(n) * exp(-0.5 * z^2 * (n - 1) / n))
  x
}

uip_jabp <- function(p, n) {
  z <- stats::qnorm(1 - p / 2)
  x <- (sqrt(n) * exp(-0.5 * z^2 * (n - 1) / n))
  x
}

jab_bias <- function(n, theta, theta0 = 0, sigma = 1) {
  analytic_bf(theta, n, theta0, sigma) /
    uip_jab(theta, n)
}

jab_bias_approx <- function(n, theta) {
  exp((1-theta^2) / (2 * n))
}
