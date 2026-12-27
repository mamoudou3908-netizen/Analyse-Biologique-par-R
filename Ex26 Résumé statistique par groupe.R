groupe <- c("Témoin","Traitement","Témoin","Traitement")
valeur <- c(10, 15, 12, 18)

data <- data.frame(groupe, valeur)

tapply(data$valeur, data$groupe,mean)
summary(data)