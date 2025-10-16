# Function to estimate pi using Buffon's Needle experiment
#' - Calls `runif` to get N random numbers for the distance from needle center to nearest line
#' - Calls `runif` to get N random numbers for the angle between needle and lines
#' - Needle crosses if x <= (l/2) * sin(theta)
#' @param N Integer. The number of needle drops.
#' @param l Numeric. The length of the needle. 
#' @param t Numeric. The distance between two adjacent parallel lines.
#' @returns `pi_est`: The estimated value of π.

buffon_needle <- function(N = 10000, l = 0.5, t = 1) {
  if (l > t) stop("Needle length must not exceed the line spacing (l <= t).")
  
  x <- runif(N, 0, t / 2)      
  theta <- runif(N, 0, pi / 2) 
  
  hits <- sum(x <= (l / 2) * sin(theta))
  
  pi_est <- (2 * l * N) / (t * hits)
  return (pi_est)
}
