jour <- c(1, 2, 3, 4, 5)
croissance <- c(2, 3, 5, 7, 9)
plot(jour, croissance, type="l",
     main="Croissance biologique",
     xlab="Jour",
     ylab="Croissance")

mean(croissance)