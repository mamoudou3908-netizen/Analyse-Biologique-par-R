nom <- c("A","B","C","D")
poids <- c(60, 55, 70, 65)
data <- data.frame (nom, poids)
data [order(data$poids),]