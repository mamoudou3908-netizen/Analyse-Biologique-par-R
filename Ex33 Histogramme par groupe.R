par(mfrow = c(1, 2))

hist(
  patients$IMC[patients$Sexe == "H"],
  main = "IMC Hommes",
  xlab = "IMC"
)

hist(
  patients$IMC[patients$Sexe == "F"],
  main = "IMC Femmes",
  xlab = "IMC"
)

par(mfrow = c(1, 1))