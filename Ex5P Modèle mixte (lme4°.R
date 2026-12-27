install.packages("lme4")   # seulement la première fois

library(lme4)

modele_mixte <- lmer(
  Glycemie ~ Jour + (1 | Patient),
  data = data_long
)

summary(modele_mixte)