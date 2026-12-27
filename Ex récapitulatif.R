#Créer un data.frame
espece <- c("chat","chien","lapin","chat","souris","chien")
poids <- c(4, 20, 2, 5, 1.76, 18)

data <- data.frame(espece, poids)
print(data)
tapply(data$poids, data$espece, mean)
boxplot(poids ~ espece, data = data,
        main="Poids par espèce",
        col="lightgreen")