espece <- c("A","A","B","B","A")
poids <- c(10, 12, 15, 14, 11)
data <- data.frame(espece, poids)
tapply(data$poids, data$espece, mean)