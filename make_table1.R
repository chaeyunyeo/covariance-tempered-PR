raw <- read.csv("results/raw_results.csv")

cells <- raw[c("n", "method", "model")]
means <- tapply(raw$trace_correlation, cells, mean)
se <- tapply(raw$trace_correlation, cells, function(x) sd(x) / sqrt(length(x)))

table1 <- data.frame(n = as.integer(rownames(means)))
for (model in 1:3) {
  for (method in c("alpha0", "alpha0.5", "alpha1", "Std")) {
    table1[[paste0("Model", model, "_", method)]] <- sprintf("%.4f", means[, method, model])
  }
}

print(table1, row.names = FALSE)
cat("Largest standard error:", round(max(se), 4), "\n")
write.csv(table1, "results/table1.csv", row.names = FALSE, quote = FALSE)
