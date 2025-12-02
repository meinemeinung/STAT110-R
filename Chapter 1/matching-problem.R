# De MonMort Problem / Dearrangement

n <- 1000 # Number of positions / cards
k <- 1e4 # Number of trials

simulate_match <- function(n){
  sum(sample(n)==(1:n))
}

matches <- replicate(k, simulate_match(n))
plimit <- 1 - 1/exp(1)
cat("De Monmort Problem\n") # Use cat for concatenating string
cat("Probability match occurs:", mean(matches >= 1), "\n")
cat("Limit Probability:", plimit, "\n")

# Expected Number of Matches
cat("Expected Number of Matches:", mean(matches), "\n")