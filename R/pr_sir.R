matpower <- function(A, power) {
  e <- eigen(A, symmetric = TRUE)
  e$vectors %*% (e$values^power * t(e$vectors))
}

# m directions from N(0, var(Y)^(-alpha)), scaled to unit length
draw_directions <- function(Y, m, alpha) {
  q <- ncol(Y)
  G <- matrix(rnorm(m * q), m, q)
  if (alpha > 0) {
    S <- var(Y) + 1e-8 * diag(q)  # for numerical stability
    G <- G %*% chol(matpower(S, -alpha))
  }
  G / sqrt(rowSums(G^2))
}

# slice labels 1, ..., h
slice_response <- function(y, h) {
  n <- length(y)
  y <- y + 1e-5 * mean(y) * rnorm(n)  # break ties
  cuts <- sort(y)[(1:(h - 1)) * round(n / h) + 1]
  findInterval(y, cuts) + 1
}

# Covariance-tempered projective resampling with SIR
# X: n x p, Y: n x q, h: number of slices, d: dimension of the central subspace,
# alpha: tempering level, m: number of directions
pr_sir <- function(X, Y, h, d, alpha, m = 2000) {
  n <- nrow(X)
  p <- ncol(X)
  TY <- Y %*% t(draw_directions(Y, m, alpha))
  Sx <- matpower(var(X), -1 / 2)
  Z <- scale(X, scale = FALSE) %*% Sx

  M <- matrix(0, p, p)
  for (j in 1:m) {
    slice <- slice_response(TY[, j], h)
    sums <- rowsum(Z, slice)
    M <- M + crossprod(sums / sqrt(tabulate(slice, h))) / n
  }
  Sx %*% eigen(M / m, symmetric = TRUE)$vectors[, 1:d, drop = FALSE]
}

# squared trace correlation between span(A) and span(B)
trace_cor <- function(A, B) {
  sum(crossprod(qr.Q(qr(A)), qr.Q(qr(B)))^2) / ncol(A)
}
