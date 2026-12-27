patient <- c("P1","P2","P3","P4","P5")
glycemie <- c(0.9,1.1,1.3,1.0,1.2)

data <- data.frame(patient, glycemie)

print(data)
mean(data$glycemie)

data$etat <- ifelse(data$glycemie < 1.1, "Normal", "Élevé")
print(data)
