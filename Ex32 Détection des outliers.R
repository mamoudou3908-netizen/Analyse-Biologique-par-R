boxplot(patients$Glycemie, main="Boxplot Glycemie") 
outliers <- boxplot.stats(patients$Glycemie)$out 
outliers 

boxplot(
  patients$Glycémie,
  main = "Détection des valeurs aberrantes de la glycémie",
  ylab = "Glycémie"
)
