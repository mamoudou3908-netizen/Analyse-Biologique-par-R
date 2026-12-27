taille <- c(1.60, 1.70, 1.65)
poids <- c(55, 70, 60)
data <- data.frame(taille, poids)

data$IMC <- data$poids / (data$taille^2)
print(data)
