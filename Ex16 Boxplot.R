#Tracer un boxplot des poids par espèce
boxplot(poids ~ espece, data=data,
        main="Poids par espèce",
        col="pink")