SESyes = c(26, 36, 277)
SESno = c(68, 47, 392)
stores.survey=as.data.frame(rbind(SESyes, SESno))
chisq.test(stores.survey)

x=c(68,507)
y=c(26,339)
