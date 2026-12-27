cor(data$Poids, data$Glycémie)
plot(data$Poids, data$Glycémie,
     main = "Poids vs Glycémie",
     xlab = "Poids (kg)",
     ylab = "Glycémie (g/L)",
     pch=19)