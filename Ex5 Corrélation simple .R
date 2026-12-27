taille <- c(150, 160, 165, 170, 175)
poids <- c(50, 55, 60, 65, 70)

cor(taille, poids) 
plot(taille, poids, 
     main="Relation taille-poids", 
     xlab="Taille (cm)", 
     ylab="Poids (kg)",
     pch=19)
  
