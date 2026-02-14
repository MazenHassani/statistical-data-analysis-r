library(Rmisc)

mydata<-read.csv("C:/Users/mazen/Desktop/University/M6/HW1/Davis.csv")
head(mydata)

t.test(mydata$weight, mydata$repwt,paired=TRUE)

