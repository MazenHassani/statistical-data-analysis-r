### Odds
probs<-seq(from =0.0, to =0.999, by =0.05)
odds<-probs/(1-probs)
 print(odds)
plot(probs,odds)

logodds<-log(odds)
print(logodds)

plot(probs,logodds,col="red")

par(mfrow=c(1,2))    # set the plotting area into a 1*2 array
plot(probs,odds)
plot(probs,logodds,col="red")

### Example 1
#### Only summary data avaliable
edu <- read.table(text = "EIP MOMHS FREQ
                 0 0 508
                 1 0 45
                 0 1 590
                 1 1 33", header = TRUE)
mod <- glm(EIP ~ MOMHS, edu, family = binomial, weights = FREQ)
summary(mod) 

##### Example 2 - Graduate admition
library(aod)
library(ggplot2)

### Import data 
library(readr)
admin <- read_csv("C:/Users/mazen/Desktop/University/M6 - Statistical Data Analysis/Lecture9/binary.csv")
View(admin)

### Descriptive statistics
summary(admin)

sapply(admin, sd)

## two-way contingency table of categorical outcome and predictors we want
## to make sure there are not 0 cells
xtabs(~admit + rank, data = admin)

admin$rank <- factor(admin$rank)
mylogit <- glm(admit ~ gre + gpa + rank, data = admin, family = "binomial")
summary(mylogit)

## CIs using profiled log-likelihood
confint(mylogit)

## CIs using standard errors
confint.default(mylogit)

wald.test(b = coef(mylogit), Sigma = vcov(mylogit), Terms = 4:6)


#test that the coefficient for rank=2 is equal to the coefficient for rank=3
l <- cbind(0, 0, 0, 1, -1, 0)
wald.test(b = coef(mylogit), Sigma = vcov(mylogit), L = l)

## odds ratios only
exp(coef(mylogit))

## odds ratios and 95% CI
exp(cbind(OR = coef(mylogit), confint(mylogit)))

### Predicted probability
newdata1 <- with(admin, data.frame(gre = mean(gre), gpa = mean(gpa), rank = factor(1:4)))

## view data frame
newdata1


newdata1$rankP <- predict(mylogit, newdata = newdata1, type = "response")
newdata1

newdata2 <- with(admin, data.frame(gre = rep(seq(from = 200, to = 800, length.out = 100),
                                              4), gpa = mean(gpa), rank = factor(rep(1:4, each = 100))))

newdata3 <- cbind(newdata2, predict(mylogit, newdata = newdata2, type = "link",
                                    se = TRUE))
newdata3 <- within(newdata3, {
  PredictedProb <- plogis(fit)
  LL <- plogis(fit - (1.96 * se.fit))
  UL <- plogis(fit + (1.96 * se.fit))
})

## view first few rows of final dataset
head(newdata3)

ggplot(newdata3, aes(x = gre, y = PredictedProb)) + geom_ribbon(aes(ymin = LL,
                                                                    ymax = UL, fill = rank), alpha = 0.2) + geom_line(aes(colour = rank),
                                                                                                                      size = 1)

### Model fit
with(mylogit, null.deviance - deviance)
with(mylogit, df.null - df.residual)
with(mylogit, pchisq(null.deviance - deviance, df.null - df.residual, lower.tail = FALSE))
logLik(mylogit)

### complete separation
y<- c(0,0,0,0,1,1,1,1)
x1<-c(1,2,3,3,5,6,10,11)
x2<-c(3,2,-1,-1,2,4,1,0)
m1<- glm(y~ x1+x2, family=binomial)

