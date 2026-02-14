library(ggplot2)
mydata=read.csv("C:/Users/mazen/Desktop/University/M6 - Statistical Data Analysis/HW4/mammals.csv")
head (mydata)
plot(mydata)
plot(mydata$Gestation~mydata$Birthwgt)
model = lm(Gestation~Birthwgt, data=mydata)
model
summary(model)

fit <- lm(Gestation ~ Birthwgt, data = mydata) # fit the model
mydata$predicted <- predict(fit)   # Save the predicted values
mydata$residuals <- residuals(fit) # Save the residual values
ggplot(mydata, aes(x = Birthwgt, y = Gestation)) +
  geom_smooth(method = "lm", se = FALSE, color = "lightgrey") +     # regression line  
  geom_segment(aes(xend = Birthwgt, yend = predicted), alpha = .2) +      # draw line from point to line
  geom_point(aes(color = abs(residuals), size = abs(residuals))) +  # size of the points
  scale_color_continuous(low = "green", high = "red") +             # colour of the points mapped to residual size - green smaller, red larger
  guides(color = FALSE, size = FALSE) +                             # Size legend removed
  geom_point(aes(y = predicted), shape = 1) +
  theme_bw()

plot(log1p(Gestation) ~ log1p(Birthwgt), data = mydata)
log.model = lm(log1p(Gestation) ~ log1p(Birthwgt), data = mydata)
summary(log.model)

fit2 <- lm(log1p(Gestation) ~ log1p(Birthwgt), data = mydata) # fit the model
mydata$predicted <- predict(fit)   # Save the predicted values
mydata$residuals <- residuals(fit) # Save the residual values
ggplot(mydata, aes(x = Birthwgt, y = Gestation)) +
  geom_smooth(method = "lm", se = FALSE, color = "lightgrey") +     # regression line  
  geom_segment(aes(xend = Birthwgt, yend = predicted), alpha = .2) +      # draw line from point to line
  geom_point(aes(color = abs(residuals), size = abs(residuals))) +  # size of the points
  scale_color_continuous(low = "green", high = "red") +             # colour of the points mapped to residual size - green smaller, red larger
  guides(color = FALSE, size = FALSE) +                             # Size legend removed
  geom_point(aes(y = predicted), shape = 1) +
  theme_bw()

