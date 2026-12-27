patients$Poids_z <- scale(patients$Poids) 

patients$Poids_z <- as.numeric(scale(patients$Poids))

str(patients)

mean(patients$Poids_z)
sd(patients$Poids_z)

