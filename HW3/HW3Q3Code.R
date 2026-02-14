mydata=read.csv("C:/Users/mazen/Desktop/University/M6 - Statistical Data Analysis/HW3/autistic_iqs.csv")

autistic <- subset(mydata, mydata$autistic==1)
control <- subset(mydata, mydata$autistic==0)

autistic_wechsler_mean = mean(autistic$wechsler)
autistic_wechsler_sd = sd(autistic$wechsler)

autistic_raven_mean = mean(autistic$raven)
autistic_raven_sd = sd(autistic$raven)

control_wechsler_mean = mean(control$wechsler)
control_wechsler_sd = sd(control$wechsler)

control_raven_mean = mean(control$raven)
control_raven_sd = sd(control$raven)

autistic_wechsler <- rnorm(15, mean = autistic_wechsler_mean, sd = autistic_wechsler_sd)
control_wechsler <- rnorm(15, mean = control_wechsler_mean, sd = control_wechsler_sd)

t.test(autistic_wechsler, control_wechsler, var.equal = TRUE)

autistic_raven <- rnorm(15, mean = autistic_raven_mean, sd = autistic_raven_sd)
control_raven <- rnorm(15, mean = control_raven_mean, sd = control_raven_sd)

t.test(autistic_raven, control_raven, var.equal = TRUE)


t.test(autistic_wechsler, autistic_raven, paired = TRUE, alternative = "two.sided")
