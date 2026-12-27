nom <- c("S1","S2","S3","S4")
ph <- c(6.5, 7.0, 7.2, 6.8)
temp <- c(25, 27, 26, 24)
data <- data.frame(nom, ph, temp)
data$ph
data[, c("ph", "temp")]