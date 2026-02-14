library(readr)
Publish <- read_csv("C:/Users/mazen/Desktop/University/M6 - Statistical Data Analysis/Lecture9/Publish.csv")
###Parsed with column specification:
  cols(
    YEAR = col_integer(),
    Journals = col_integer()
  )
Publish$Year<-Publish$YEAR-1990

View(Publish)

plot(Publish$Year,Publish$Journals,pch=15,col="blue") 
axis(1, at=1:7, labels=Publish$YEAR)
reg1 <- lm(Journals~Year,data=Publish) 
summary(reg1)

with(Publish,plot(Year, Journals,pch=15,col="blue"),axis(1, at=1:7, labels=Publish$YEAR))
abline(reg1, axis(1, at=1:7, labels=Publish$YEAR))

par(mfrow=c(2,2)) # Change the panel layout to 2 x 2
plot(reg1)

#### prinitng standardised residuals
publish.stdres = rstandard(reg1)
publish.stdres

### printing residuals
publish.res = resid(reg1)
publish.res

### printing residuals
Publish$LogJ<-log10(Publish$Journals) ## Transform
View(Publish)


##### predicted
newdata = data.frame(Year=c(1:7))
newdata
reg1
predict<-predict(reg1, newdata=newdata) 

cookd <- cooks.distance(reg1)
cookd

#### leverage value (hatvalue in R)
hatvalues(reg1)


lookup=data.frame(newdata,predict,publish.res,publish.stdres,cookd)
print(lookup)

fitted(reg1)
library(xlsx)
write.xlsx(lookup, "C:/Leah/Harbor2018/Lecture Notes/PPredict.xlsx", sheetName="Sheet1")

#######
###### Let's try to improve the model
Publish$LogJ<-log10(Publish$Journals) ## Transform

par(mfrow=c(1,1)) # Change the panel back to one
with(Publish,plot(Year, LogJ,pch=15,col="blue"),axis(1, at=1:7, labels=Publish$YEAR))

reg2 <- lm(LogJ~Year,data=Publish) 
summary(reg2)

abline(reg2, axis(1, at=1:7, labels=Publish$YEAR))
par(mfrow=c(2,2)) # Change the panel layout to 2 x 2
plot(reg2)