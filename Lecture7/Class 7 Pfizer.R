#install.packages("epitools")
library(epitools)
### Pfizer numbers
RRtable<-matrix(c(21720,21728,8,162),nrow = 2, ncol = 2)
RRtable
Pfizer<-riskratio.wald(RRtable,rev='r')
Pfizer$measure[2,3]
### Percent decrease
point_estimate=1-Pfizer$measure[2,1]
Low=1-Pfizer$measure[2,2]
Upper=1-Pfizer$measure[2,3]
out=100*c(point_estimate,Upper,Low)
out