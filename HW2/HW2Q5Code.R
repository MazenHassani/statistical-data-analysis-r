library(distributions3)
t_stat <- (62500 - 60000) / (15500 / sqrt(23))
t_stat

tDis <- StudentsT(df = 22)  # make a T distribution

# P_Value for one-sided : P(tDis) > 0.77
1 - cdf(tDis, t_stat)

# P_Value for one-sided : P(tDis) < 0.77
cdf(tDis, t_stat)

# P_Value for two-sided :
1 - cdf(tDis, abs(t_stat)) + cdf(tDis, -abs(t_stat))


