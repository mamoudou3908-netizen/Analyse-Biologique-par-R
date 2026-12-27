# ==================================================
# ANALYSE EN COMPOSANTES PRINCIPALES (ACP)
# ==================================================

# 1. Définir le dossier de travail
setwd("~/PROJETS R/Int/Intermediaire")

# Vérifier les fichiers présents
list.files()


# 2. Importer les données
patients <- read.csv2(
  "patients.csv",
  fileEncoding = "Latin1"
)


# 3. Vérifier les données
names(patients)

str(patients)

head(patients)


# 4. Convertir les variables en numérique
patients$Taille <- as.numeric(patients$Taille)

patients$Glycémie <- as.numeric(patients$Glycémie)


# 5. Calculer l'IMC
patients$IMC <- patients$Poids / (patients$Taille^2)


# 6. Vérifier le tableau après les modifications
str(patients)

head(patients)


# 7. Sélectionner les variables numériques pour l'ACP
data_num <- patients[, c(
  "Poids",
  "Taille",
  "IMC",
  "Glycémie"
)]


# 8. Vérifier les données utilisées pour l'ACP
str(data_num)

summary(data_num)


# 9. Vérifier les valeurs manquantes
colSums(is.na(data_num))


# 10. Réaliser l'ACP
# scale. = TRUE permet de standardiser les variables
pca <- prcomp(
  data_num,
  scale. = TRUE
)


# 11. Afficher le résumé de l'ACP
summary(pca)


# 12. Afficher les écarts-types des composantes
pca$sdev


# 13. Afficher les coordonnées des patients
pca$x


# 14. Afficher les contributions des variables
pca$rotation


# 15. Graphique des valeurs propres
plot(
  pca,
  main = "Éboulis des valeurs propres"
)


# 16. Graphique des individus
plot(
  pca$x[, 1],
  pca$x[, 2],
  xlab = "Composante principale 1",
  ylab = "Composante principale 2",
  main = "Projection des patients sur les axes ACP",
  pch = 19
)

# Ajouter les numéros des patients
text(
  pca$x[, 1],
  pca$x[, 2],
  labels = 1:nrow(patients),
  pos = 3
)


# 17. Graphique des variables
plot(
  pca$rotation[, 1],
  pca$rotation[, 2],
  xlab = "Composante principale 1",
  ylab = "Composante principale 2",
  main = "Projection des variables",
  xlim = c(-1, 1),
  ylim = c(-1, 1),
  pch = 19
)

# Ajouter les noms des variables
text(
  pca$rotation[, 1],
  pca$rotation[, 2],
  labels = rownames(pca$rotation),
  pos = 3
)


# 18. Afficher le tableau final
patients