modele_log <- glm(Diabete ~ Age + IMC, 
                  data=patients, 
                  family=binomial) 
summary(modele_log) 
