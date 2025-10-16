# Verify the estimated value returned from the function is resonably close to pi

source("func_buffon_needle.R")

set.seed(123)
N = 100000
result <- buffon_needle(N = N, l = 1, t = 1)

cat("Estimated π:", result, "\n")
cat("True π:", pi, "\n")
cat("Difference:", abs(result - pi), "\n")

num_rep <- 100

est_values <- matrix(0, nrow = num_rep, ncol = 1) # 4 versions of the estimator

for(rr in seq_len(num_rep)) {
  est_values[rr, 1] <- buffon_needle(N = N, l = 1, t = 1)
}

boxplot(est_values)
