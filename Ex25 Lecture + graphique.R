data <- read.table("donnees.txt", header = TRUE, sep = "")

plot(data$temp,
     main="Température",
     ylab="°C",
     xlab="Individus",
     pch=19)
