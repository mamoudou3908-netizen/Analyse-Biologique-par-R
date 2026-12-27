modele <- lm(Glycémie ~ Poids, data=data)
summary(modele)

plot(data$Poids, data$Glycémie)
abline(modele, col= "blue")


