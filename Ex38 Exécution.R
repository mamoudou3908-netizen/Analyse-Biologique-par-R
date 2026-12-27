patients$proba_diabete <- predict(modele_log, type="response") 
head(patients$proba_diabete) 
