stats_var <- function(x) {
  c(
    moyenne = mean(x, na.rm = TRUE),
    ecart_type = sd(x, na.rm = TRUE)
  )
}

stats_var(patients$Glycémie)
