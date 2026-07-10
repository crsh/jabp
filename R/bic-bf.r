t_bicbf <- function(t, n, samples = 1, ess = NULL, null_centered_prior = TRUE) {
  if(is.null(ess)) ess <- n
  ess <- ess + 1
  delta_ll <- n / 2 * log(1 + t^2 / (n - samples)) # Stuart & Kendal (1961, p. 225)
  delta_ll  <- delta_ll / (n / (n - null_centered_prior * samples / 2)) # Eqs. 4 and 5, Wagenmakers (2021)
  delta_bic <- -log(ess) + 2 * delta_ll
  exp(delta_bic / 2)
}

chi2_bicbf <- function(x, n, df = 1) {
  delta_ll <- -0.5 * x
  exp(0.5 * df * log(n) + delta_ll) |>
    as.numeric()
}

chi2p_bicbf <- function(x, n, df = 1) {
  chi2 <- qchisq(1-x, df = 1)
  chi2_bicbf(chi2, n, df)
}
