
library(readxl)
hire <- read_excel("F:/Harbor 2021/Final Lecutres Note/Class13Example.xlsx")
View(hire)

hire$BigFirm<-hire$`BigFirm `
head(hire)
hire$`BigFirm `
wilcox.test(hire$Student,hire$BigFirm,mu=0,paired = TRUE,conf.int = TRUE)
t.test(hire$Student,hire$BigFirm,paired = TRUE,conf.int = TRUE)

# the correlation between the MPG and horsepower

cor.test(hire$Student,hire$BigFirm, method = "spearman")

cor.test(hire$Student,hire$BigFirm, method = "pearson")



library(ggplot2)
ggplot(data = hire, aes(x = Student, y = BigFirm)) +
  geom_point() +
  geom_smooth(method='lm') +
  xlab('Student') +
  ylab('BigFirm') +
  ggtitle('Student vs Big Firm Attribute')

plot(cor.test(hire$Student ~ hire$BigFirm))

    


with(hire, scatter.smooth(Student, BigFirm))
## or with dotted thick smoothed line results :
with(hire, scatter.smooth(Students, BigFirm, lpars =
                            list(col = "red", lwd = 3, lty = 3)))

Sport<- read_csv("F:/Harbor 2021/Final Lecutres Note/Sport.csv")
Sport$x <- as.factor(Sport$sport)
nlevels(Sport$x)

kruskal.test(Sport$aer~Sport$x) 
pairwise.wilcox.test(Sport$aer, g = x)


ggplot(Sport, aes(x=x, y=aer)) + 
  geom_boxplot()
  