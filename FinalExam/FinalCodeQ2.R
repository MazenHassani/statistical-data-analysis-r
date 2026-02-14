install.packages("DescTools")
library(DescTools)

mydata=read.csv("C:/Users/mazen/Desktop/University/M6 - Statistical Data Analysis/FinalExam/Q2.csv")
head (mydata)
md = median(mydata$measurements)
SignTest(mydata$measurements, md = md, alternative = "greater",conf.level = 0.95)
SignTest(mydata$measurements, md = md, alternative = "two.sided",conf.level = 0.95)

x <- c(7.8, 6.6, 6.5, 7.4, 7.3, 7., 6.4, 7.1, 6.7, 7.6, 6.8)
SignTest(x, md = 6.5)
