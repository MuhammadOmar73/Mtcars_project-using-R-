data("mtcars")

str(mtcars)
summary(mtcars)

hist(mtcars$mpg,
     main = "Distribute of miles per gallon (MPG)",
     xlab = "MPG",
     col = 'lightgreen',border = 'white')

boxplot(mpg ~ cyl, data = mtcars,
        main = "MPG vs cylinder",
        xlab = "Number of cylinder",
        ylab = "Miles per gallon",
        col=c('lightgreen','salmon','red'))




par(mfrow=c(2,2))
plot(mtcars$hp, mtcars$mpg,
     main = "MPG vs horspower",
     xlab = "Horsepower",
     ylab = "MPG",pch=19,col="lightgreen")

plot(mtcars$disp,mtcars$mpg,
     main = "MPG vs displacement",
     xlab = "displacement",
     ylab = "MPG",pch=19, col="lightblue")

plot(mtcars$drat,mtcars$mpg,
     main = "MPG vs rear axie ratio",
     xlab = "drat",
     ylab = "MPG",pch=19, col="salmon")

plot(mtcars$wt, mtcars$mpg,
     main = "MPG vs weight",
     xlab = "weight",
     ylab = "MPG",pch=19,col="green")


par(mfrow=c(1,1))
cor_matrix<- cor(mtcars,method = "pearson")
cor_matrix

mpg_corr <- sort(cor_matrix[,"mpg"], decreasing = TRUE)
mpg_corr

max_var<- names(mpg_corr[2])
min_var<- names(tail(mpg_corr,1))


cat("strong Positive corr with MPG:", max_var, mpg_corr[2], "\n")
cat("strong Neg corr with MPG:", min_var, mpg_corr[min_var], "\n")


