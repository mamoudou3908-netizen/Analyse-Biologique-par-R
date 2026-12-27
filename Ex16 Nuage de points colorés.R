plot(data$Poids, data$Glycémie,
     col = ifelse(data$Sexe == "H", "blue", "red"),
     pch = 19,
     xlab = "Poids",
     ylab = "Glycémie",
     main = "Poids vs Glycémie par sexe")

legend("topright",
       legend = c("Homme", "Femme"),
       col = c("blue", "red"),
       pch = 19)