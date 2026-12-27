table(data$Sexe, data$Classe_IMC)
barplot(table(data$Sexe, data$Classe_IMC),beside = TRUE, legend= TRUE)
prop.table(table(data$Sexe, data$Classe_IMC))