# Synthetic demonstration data only: no participant records or original survey text.
simulate_families <- function(n = 120L, seed = 2026L) {
  set.seed(seed)
  severity <- factor(sample(c("Low", "Moderate", "High"), n, replace = TRUE),
                     levels = c("Low", "Moderate", "High"), ordered = TRUE)
  severity_num <- as.integer(severity)
  age <- sample(27:60, n, replace = TRUE)
  household_income <- round(exp(rnorm(n, log(68000), 0.45)))
  service_access <- factor(sample(c("Limited", "Adequate"), n, replace = TRUE))
  funding <- round(pmax(0, rnorm(n, 6000 + 1500*severity_num, 2500)))
  spending <- round(pmax(0, rnorm(n, 2200 + 3500*severity_num - 1000*(service_access == "Adequate"), 2500)))
  income_change <- round(rnorm(n, -1000 - 1000*severity_num, 1800))
  debt <- round(pmax(0, 0.5*spending + rnorm(n, 4000, 3500)))
  financial_decisions <- factor(ifelse(spending > 7000, "Changed", "Unchanged"))
  marital_status <- factor(sample(c("Partnered", "Single"), n, replace = TRUE))
  accommodation <- factor(sample(c("Apartment", "House"), n, replace = TRUE))
  home_mod_cost <- cut(spending/3, breaks = c(-1, 0, 1000, 2000, 5000, 10000, Inf),
                       labels = c("Nothing", "Under 1000", "1000-2000", "2000-5000",
                                  "5000-10000", "Over 10000"), include.lowest = TRUE)
  school_placement <- factor(ifelse(runif(n) < c(.15,.4,.70)[severity_num],
                                    "Specialized", "General classroom"))
  # Fabricated, deliberately generic text: not quotations from study participants.
  comments <- sample(c("transportation costs and appointment access",
                       "unclear application process and wait time",
                       "service availability and scheduling",
                       "financial planning and employment flexibility"), n, replace = TRUE)
  data.frame(age, household_income, service_access, severity, funding, spending,
             income_change, debt, financial_decisions, marital_status, accommodation,
             home_mod_cost, school_placement, comments)
}
