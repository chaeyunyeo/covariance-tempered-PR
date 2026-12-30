library(parallel)

n_rep <- 500
n_cores <- max(1, detectCores() - 1)

n_list <- c(100, 200, 400, 800, 1600)
h_list <- c(10, 10, 20, 20, 40)
seeds <- c(23260527, 29260527, 25260527)  # Models 1, 2, 3

run_one <- function(model, i, r) {
  seed <- seeds[model] + 10000 * i + r
  set.seed(seed)
  generate <- list(generate_model1, generate_model2, generate_model3)[[model]]
  dat <- generate(n_list[i])
  B <- diag(ncol(dat$X))[, 1:2]

  # the same projection seed for all methods
  fit <- function(Y, alpha) {
    set.seed(seed + 5e8)
    trace_cor(B, pr_sir(dat$X, Y, h_list[i], d = 2, alpha = alpha))
  }
  data.frame(
    model = model, n = n_list[i], rep = r,
    method = c("alpha0", "alpha0.5", "alpha1", "Std"),
    trace_correlation = c(fit(dat$Y, 0), fit(dat$Y, 0.5), fit(dat$Y, 1),
                          fit(scale(dat$Y), 0))
  )
}

grid <- expand.grid(r = 1:n_rep, i = seq_along(n_list), model = 1:3)

cl <- makeCluster(n_cores)
invisible(clusterEvalQ(cl, {
  source("R/models.R")
  source("R/pr_sir.R")
}))
clusterExport(cl, c("n_list", "h_list", "seeds"))
results <- clusterMap(cl, run_one, grid$model, grid$i, grid$r, .scheduling = "dynamic")
stopCluster(cl)

write.csv(do.call(rbind, results), "results/raw_results.csv",
          row.names = FALSE, quote = FALSE)
