weight_prevention_intervention <- rnorm(94, mean = 4.27, sd = 4.36)
usual_care_control <- rnorm(91, mean = 6.12, sd = 4.20)

t.test(weight_prevention_intervention, usual_care_control, var.equal = TRUE)

BPM_pre <- rnorm(25, mean = 81.3, sd = 6.3)
BPM_post <- rnorm(25, mean = 84.9, sd = 4.7)

t.test(BPM_pre, BPM_post, paired = TRUE, alternative = "two.sided")

