# Models 1-3 in Section 4

generate_model1 <- function(n) {
  X <- matrix(rnorm(n * 6), n, 6)
  eps <- matrix(rnorm(n * 5), n, 5)
  Y <- cbind(
    X[, 1] + eps[, 1],
    (X[, 2]^2 - 1) / sqrt(2) + eps[, 2],
    X[, 1] * X[, 2] + eps[, 3],
    0.1 * eps[, 4],
    0.2 * eps[, 5]
  )
  list(X = X, Y = Y)
}

generate_model2 <- function(n) {
  X <- matrix(rnorm(n * 6), n, 6)
  eps1 <- matrix(rnorm(n * 3), n, 3)
  R <- matrix(0.4, 3, 3)
  diag(R) <- 1
  eps2 <- matrix(rnorm(n * 3), n, 3) %*% chol(R)
  Y <- cbind(
    X[, 1] + X[, 2] + 0.5 * eps1[, 1],
    abs(X[, 1]) - sqrt(2 / pi) + 0.5 * eps1[, 2],
    tanh(X[, 2]) + 0.5 * eps1[, 3],
    6 * eps2[, 1],
    3 * eps2[, 2],
    5 * eps2[, 3]
  )
  list(X = X, Y = Y)
}

generate_model3 <- function(n) {
  X <- matrix(rnorm(n * 20), n, 20)
  eps <- matrix(rnorm(n * 12), n, 12)
  Y <- cbind(
    2 * (2 * X[, 1] + 0.5 * eps[, 1]),
    3 * sin(X[, 2]) + 0.5 * eps[, 2],
    1.5 * X[, 1] * X[, 2] + 0.5 * eps[, 3],
    1.5 * ((X[, 1] + X[, 2])^2 - 2) / sqrt(8) + 0.5 * eps[, 4],
    4 * eps[, 5:6],
    0.3 * eps[, 7:12]
  )
  list(X = X, Y = Y)
}
