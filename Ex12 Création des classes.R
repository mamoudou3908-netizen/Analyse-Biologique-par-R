data$Classe_IMC <- cut(data$IMC,
                       breaks = c(-Inf, 18.5, 25, Inf),
                       labels = c("Maigre", "Normal", "Surpoids"))
head(data)
