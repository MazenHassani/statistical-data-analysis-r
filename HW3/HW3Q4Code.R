mydata=read.csv("C:/Users/mazen/Desktop/University/M6 - Statistical Data Analysis/HW3/teensmokers.csv")
head (mydata)

quit <- subset(mydata, mydata$smoke3month==1)
no_quit<- subset(mydata, mydata$smoke3month==0)

interversion_quit <- subset(quit, quit$intervention==1)
interversion_no_quit <- subset(no_quit, no_quit$intervention==1)

regular_care_quit <- subset(quit, quit$intervention==0)
regular_care_no_quit <- subset(no_quit, no_quit$intervention==0)

female_quit <- subset(quit, quit$sexfemale==1)
female_no_quit <- subset(no_quit, no_quit$sexfemale==1)

male_quit <- subset(quit, quit$sexfemale==0)
male_no_quit <- subset(no_quit, no_quit$sexfemale==0)

intervention = c(35, 44)
regular_care = c(15, 6)
smoking1.survey=as.data.frame(rbind(intervention, regular_care))
chisq.test(smoking1.survey)
fisher.test(smoking1.survey)
females = c(37, 42)
males = c(12, 9)
smoking2.survey=as.data.frame(rbind(females, males))
chisq.test(smoking2.survey)
fisher.test(smoking2.survey)
