patients$Classe_Age <- cut(patients$Age, 
                       breaks=c(-Inf,30,60,Inf), 
                       labels=c("Jeune","Adulte","Senior")) 
