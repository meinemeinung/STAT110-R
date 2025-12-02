# Newton-Pepys Problem

simulate_n_dice <- function(n){
  sum(sample(6, n, replace=TRUE)==6)
}

n = 5e4
r6 <- replicate(n, simulate_n_dice(6))
p6 <- sum(r6 >= 1)/n

r12 <- replicate(n, simulate_n_dice(12))
p12 <- sum(r12 >= 2)/n

r18 <- replicate(n, simulate_n_dice(18))
p18 <- sum(r18 >= 3)/n

cat("Probability at least 1 6, 6 dices: ", p6, "\n")
cat("Probability at least 2 6's, 12 dices: ", p12, "\n")
cat("Probability at least 3 6's, 18 dices: ", p18, "\n")