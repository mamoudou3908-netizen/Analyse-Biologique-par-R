nom <- c("A", "B", "C", "D", "E","F")
age <- c(20, 35, 40, 25, 50, 20)
data <- data.frame(nom, age)
data[data$age >30, ]
nrow(data[data$age >30,])
