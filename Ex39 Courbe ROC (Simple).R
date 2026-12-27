# install.packages("pROC") 
library(pROC) 
roc_obj <- roc(patients$Diabete, patients$proba_diabete) 
plot(roc_obj) 
library(pROC)

patients$proba_diabete <- predict(
  modele_log,
  type = "response"
)

roc_obj <- roc(
  patients$Diabete_num,
  patients$proba_diabete
)

plot(roc_obj)

auc(roc_obj)
