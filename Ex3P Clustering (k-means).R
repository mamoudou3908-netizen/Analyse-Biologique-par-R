# ==================================================
# EXERCICE : ACP ET CLASSIFICATION K-MEANS
# ==================================================

# 1. Définir le dossier de travail
setwd("~/PROJETS R/Int/Intermediaire")

# Vérifier les fichiers présents
list.files()


# 2. Importer le fichier patients.csv
patients <- read.csv2(
  "patients.csv",
  fileEncoding = "Latin1"
)


# 3. Vérifier les données
names(patients)

str(patients)

head(patients)


# 4. Convertir les variables en numériques
patients$Taille <- as.numeric(patients$Taille)

patients$Glycémie <- as.numeric(patients$Glycémie)


# 5. Calculer l'IMC
patients$IMC <- patients$Poids / (patients$Taille^2)


# 6. Vérifier les données après modification
str(patients)

head(patients)


# 7. Sélectionner les variables numériques
# utilisées pour l'ACP et le clustering
data_num <- patients[, c(
  "Poids",
  "Taille",
  "IMC",
  "Glycémie"
)]


# 8. Vérifier les données sélectionnées
str(data_num)

summary(data_num)


# 9. Vérifier les valeurs manquantes
colSums(is.na(data_num))


# ==================================================
# PARTIE 1 : ANALYSE EN COMPOSANTES PRINCIPALES
# ==================================================

# 10. Réaliser l'ACP
# scale. = TRUE standardise les variables
pca <- prcomp(
  data_num,
  scale. = TRUE
)


# 11. Résumé de l'ACP
summary(pca)


# 12. Afficher les valeurs propres
pca$sdev^2


# 13. Pourcentage de variance expliquée
variance_expliquee <- (
  pca$sdev^2 / sum(pca$sdev^2)
) * 100

variance_expliquee


# 14. Coordonnées des patients
pca$x


# 15. Contributions des variables
pca$rotation


# 16. Graphique des valeurs propres
plot(
  pca,
  main = "Éboulis des valeurs propres"
)


# 17. Projection des patients
plot(
  pca$x[, 1],
  pca$x[, 2],
  pch = 19,
  xlab = "Composante principale 1",
  ylab = "Composante principale 2",
  main = "Projection des patients sur le plan ACP"
)

# Ajouter les numéros des patients
text(
  pca$x[, 1],
  pca$x[, 2],
  labels = 1:nrow(patients),
  pos = 3
)


# ==================================================
# PARTIE 2 : CLASSIFICATION K-MEANS
# ==================================================

# 18. Standardiser les données
data_scaled <- scale(data_num)


# 19. Fixer une graine pour obtenir
# le même résultat à chaque exécution
set.seed(123)


# 20. Réaliser le K-means avec 2 groupes
kmeans_res <- kmeans(
  data_scaled,
  centers = 2,
  nstart = 25
)


# 21. Afficher le résultat général
kmeans_res


# 22. Afficher le groupe de chaque patient
kmeans_res$cluster


# 23. Ajouter les clusters au tableau patients
patients$Cluster <- kmeans_res$cluster


# 24. Afficher les patients et leurs groupes
patients


# 25. Afficher les variables importantes
# avec le numéro du cluster
patients[, c(
  "Age",
  "Poids",
  "Taille",
  "IMC",
  "Glycémie",
  "Sexe",
  "Cluster"
)]


# 26. Nombre de patients par cluster
table(patients$Cluster)


# 27. Moyenne des variables dans chaque cluster
aggregate(
  data_num,
  by = list(Cluster = patients$Cluster),
  FUN = mean
)


# ==================================================
# PARTIE 3 : VISUALISATION DES CLUSTERS SUR L'ACP
# ==================================================

# 28. Afficher les clusters sur le plan ACP
plot(
  pca$x[, 1],
  pca$x[, 2],
  col = patients$Cluster,
  pch = 19,
  xlab = "Composante principale 1",
  ylab = "Composante principale 2",
  main = "Clusters des patients sur le plan ACP"
)


# 29. Ajouter les numéros des patients
text(
  pca$x[, 1],
  pca$x[, 2],
  labels = 1:nrow(patients),
  pos = 3
)


# 30. Ajouter une légende
legend(
  "topright",
  legend = paste(
    "Cluster",
    sort(unique(patients$Cluster))
  ),
  col = sort(unique(patients$Cluster)),
  pch = 19
)


# ==================================================
# PARTIE 4 : EXPORTATION DES RÉSULTATS
# ==================================================

# 31. Exporter les résultats
write.csv2(
  patients,
  "resultats_ACP_Kmeans.csv",
  row.names = FALSE
)


# 32. Vérifier que le fichier a été créé
file.exists(
  "resultats_ACP_Kmeans.csv"
)