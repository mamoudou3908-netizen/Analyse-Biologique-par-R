ab <- table(patients$Sexe, patients$Classe_Age) 
ab
prop.table(ab)
prop.table(ab, margin = 1) * 100
