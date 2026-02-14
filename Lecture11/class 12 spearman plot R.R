
# the correlation between the MPG and horsepower

data(mtcars)
#Spearman correlation test using the mtcars dataset
cor.test(mtcars$mpg, mtcars$hp,
         method = "spearman")

#Removing the warning message
cor.test(mtcars$mpg, mtcars$hp,
         method = "spearman",
         exact = FALSE)

### let's try pearson 
cor.test(mtcars$mpg, mtcars$hp,
         method = "pearson")

library(ggplot2)
ggplot(data = mtcars, aes(x = hp, y = mpg)) +
  geom_point() +
  geom_smooth(method='lm') +
  xlab('MPG') +
  ylab('Horse Power') +
  ggtitle('MPG vs. Horese Power: Entire Sample')

plot(mtcars$mpg ~ mtcars$hp)
    


with(mtcars, scatter.smooth(mpg, hp))
## or with dotted thick smoothed line results :
with(mtcars, scatter.smooth(mpg, hp, lpars =
                            list(col = "red", lwd = 3, lty = 3)))