ess_uip <- function(d, epsilon) {
  threshold <- 1 + epsilon

  max_flip <- bias_flip(1)

  f <- function(n, d_val, threshold) {
    flip_point <- bias_flip(n)

    if(d_val < flip_point) {
      target <- threshold
    } else {
      target <- 2 - threshold
    }
    (target - bias(n, d_val))^2
  }
5
  if(d < 1 | d > max_flip * threshold) {
    opt <- optim(1, f, d_val = d, threshold = threshold, method = "L-BFGS-B", lower = 1e-6, upper = Inf)
    return(opt$par)
  } else {
    n <- seq(0.01, 40, length.out = 9999)

    n_min <- sapply(n, f, d_val = d, threshold = threshold) |>
      which.min() |>
      (\(x) n[x])()
    return(max(c(0, n_min)))
  }
}
ess_uip <- Vectorize(ess_uip)


ess_uip_lambertW <- function(k, d, branch = "max") {
  W <- d^2
  arg <- -W * exp(-W) / k^2
  
  if(!arg >= -1/exp(1)) return(NA) # real solution exists
  
  lw0 <- lamW::lambertW0(arg)
  lwm1 <- lamW::lambertWm1(arg)

  
  if(branch == "max") {
    lw <- c(lw0, lwm1)
  } else if(branch == "Wm1") {
    lw <- lwm1
  } else if(branch == "W0") {
    lw <- lw0
  }

  n <- max(-lw / (W + lw), na.rm = TRUE)

  if(n < 0) {
    return(NA)
  } else {
    return(n)
  }
}

ess_uip_lambertW <- Vectorize(ess_uip_lambertW)
