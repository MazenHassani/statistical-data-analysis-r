library(Rmisc)

mydata<-read.csv("C:/Users/mazen/Desktop/University/M6/HW1/Davis.csv")
head(mydata)


summarySE(data = mydata, measurevar="repwt", groupvars = NULL,
          na.rm = TRUE, conf.interval = 0.95, .drop = TRUE)