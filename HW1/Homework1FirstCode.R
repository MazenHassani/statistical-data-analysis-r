library(tidyverse)
library(ggplot2)
library(hrbrthemes)

mydata<-read.csv("C:/Users/mazen/Desktop/M6/HW1/Davis.csv")
head(mydata)

#Describing Sex
bp<- ggplot(mydata, aes(x="", y=X, fill=sex))+geom_bar(width = 1, stat = "identity")
pie <- bp + coord_polar("y", start=0)
pie

#Describing weight and height
#My Source is from : https://www.r-graph-gallery.com/histogram_several_group.html

p <- mydata %>%
  ggplot( aes(x=weight, fill=sex)) +
  geom_histogram( color="#e9ecef", alpha=0.6, position = 'identity') +
  scale_fill_manual(values=c("#69b3a2", "#404080")) +
  theme_ipsum() +
  labs(fill="")

p2 <- mydata %>%
  ggplot( aes(x=height, fill=sex)) +
  geom_histogram( color="#e9ecef", alpha=0.6, position = 'identity') +
  scale_fill_manual(values=c("#69b3a2", "#404080")) +
  theme_ipsum() +
  labs(fill="")