dat = read.csv("C:\\Users\\jacks\\Documents\\quasi-indep-discrete\\data-clean\\oxford-data-clean.csv")

require(abslife)

ox.haz = estimate_hazard(lifetime = dat$Zi,
                         trunc_time = dat$Yi,
                         censoring_indicator = 1 - dat$Di)

ox.cdf = calc_cdf(ox.haz)
