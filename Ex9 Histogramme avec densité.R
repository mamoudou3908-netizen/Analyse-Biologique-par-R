hist(data$IMC, prob=TRUE,
     main="Distribution de l'IMC",
     xlab = "IMC")
lines(density(data$IMC), col="red")