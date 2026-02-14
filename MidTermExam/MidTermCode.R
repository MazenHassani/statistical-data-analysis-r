CHFyes = c(146, 106, 29)
CHFno = c(750, 590, 292)
alcohol.survey=as.data.frame(rbind(CHFyes, CHFno))
chisq.test(alcohol.survey)