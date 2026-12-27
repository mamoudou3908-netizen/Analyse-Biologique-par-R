calcul_IMC <- function(poids, taille){
  imc <- poids / (taille^2)
  return(imc)
}
calcul_IMC(70, 1.75)
