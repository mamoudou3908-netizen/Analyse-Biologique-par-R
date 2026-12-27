data <- read.csv2(
  "patients.csv",
  header = TRUE,
  sep = ";",
  fileEncoding = "Latin1"
)
head(data)
str(data)