groupe <- c("A","B","A","C","B","A")
table_groupe <- table(groupe)

barplot(table_groupe,
        main="Nombre d'individus par groupe",
        col="gold")