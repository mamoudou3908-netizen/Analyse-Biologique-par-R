poids <- c(60, 65, NA, 70, 68, NA, 72)
mean(poids, na.rm = TRUE)

poids_sans_na <- na.omit(poids)
poids_sans_na
