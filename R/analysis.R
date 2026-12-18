# Adapted from the research analysis workflow. All public inputs are synthetic.
# Recode categorical spending into approximate values; open-ended upper band uses
# an explicitly assumed proxy rather than an observed amount.
convert_spending <- function(x, upper_proxy = 12000) {
  lookup <- c("Nothing" = 0, "Under 1000" = 500, "1000-2000" = 1500,
              "2000-5000" = 3500, "5000-10000" = 7500, "Over 10000" = upper_proxy)
  unname(lookup[as.character(x)])
}

validate_data <- function(d) {
  required <- c("age", "household_income", "service_access", "severity", "funding",
                "spending", "income_change", "debt", "financial_decisions",
                "marital_status", "accommodation", "home_mod_cost",
                "school_placement", "comments")
  stopifnot(all(required %in% names(d)), nrow(d) > 0,
            all(d$spending >= 0, na.rm = TRUE), all(d$funding >= 0, na.rm = TRUE),
            all(d$debt >= 0, na.rm = TRUE))
  invisible(TRUE)
}

analysis <- function(d, output_dir = "results") {
  validate_data(d)
  dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)
  d$spending_proxy <- convert_spending(d$home_mod_cost)
  d$relative_burden <- ifelse(d$household_income > 0, d$spending / d$household_income, NA_real_)
  # Financial outcomes: monotone associations, nonparametric subgroup comparisons,
  # and a multivariable linear regression (illustrative, not causal).
  spearman <- cor.test(d$age, d$spending_proxy, method = "spearman", exact = FALSE)
  funding_debt <- cor.test(d$funding, d$debt, method = "spearman", exact = FALSE)
  kw <- kruskal.test(spending ~ severity, data = d)
  regression <- lm(relative_burden ~ severity + service_access + funding, data = d)
  aov_fit <- aov(spending_proxy ~ marital_status, data = d)
  # Education access: use simulation-based p-value if expected counts are sparse.
  xtab <- table(d$severity, d$school_placement)
  chi_initial <- suppressWarnings(chisq.test(xtab, correct = FALSE))
  set.seed(2026)
  chi <- if (any(chi_initial$expected < 5)) chisq.test(xtab, simulate.p.value = TRUE, B = 5000) else chi_initial
  # Sensitivity analysis for midpoint assumptions.
  sensitivity <- data.frame(upper_proxy = c(11000, 12000, 15000))
  sensitivity$median_proxy <- sapply(sensitivity$upper_proxy, function(v)
    median(convert_spending(d$home_mod_cost, v), na.rm = TRUE))
  # Generic qualitative word counts; the demo comments are invented.
  words <- unlist(strsplit(tolower(paste(d$comments, collapse = " ")), "[^a-z]+"))
  words <- words[nchar(words) > 2 & !words %in% c("and", "the", "for", "with", "are")]
  frequency <- sort(table(words), decreasing = TRUE)
  subgroup <- aggregate(cbind(spending, funding, debt, income_change, relative_burden) ~ severity,
                        data = d, FUN = median, na.rm = TRUE)
  write.csv(subgroup, file.path(output_dir, "subgroup_medians.csv"), row.names = FALSE)
  write.csv(sensitivity, file.path(output_dir, "spending_proxy_sensitivity.csv"), row.names = FALSE)
  write.csv(data.frame(word = names(frequency), count = as.integer(frequency)),
            file.path(output_dir, "synthetic_text_frequency.csv"), row.names = FALSE)
  # Split optional decision tree by record, fit on training set only, evaluate on held-out.
  tree_result <- "Optional rpart package unavailable; tree skipped."
  if (requireNamespace("rpart", quietly = TRUE)) {
    set.seed(2027)
    train <- sample(seq_len(nrow(d)), floor(.75*nrow(d)))
    model <- rpart::rpart(severity ~ spending + income_change + school_placement + service_access,
                         data = d[train, ], method = "class",
                         control = rpart::rpart.control(minsplit = 10, cp = .02))
    pred <- predict(model, newdata = d[-train, ], type = "class")
    tree_result <- c(capture.output(print(model)),
                     capture.output(print(table(Observed = d$severity[-train], Predicted = pred))),
                     paste("Held-out accuracy:", round(mean(pred == d$severity[-train]), 3)))
  }
  results <- c("SYNTHETIC DATA DEMONSTRATION — NOT ORIGINAL STUDY RESULTS",
               "Spearman: age and recoded spending", capture.output(print(spearman)),
               "Spearman: funding and debt", capture.output(print(funding_debt)),
               "Kruskal-Wallis", capture.output(print(kw)),
               "Linear regression", capture.output(summary(regression)),
               "ANOVA (illustrative; check assumptions)", capture.output(summary(aov_fit)),
               "Chi-square", capture.output(print(chi)), "Decision tree", tree_result)
  writeLines(results, file.path(output_dir, "statistical_results.txt"))
  png(file.path(output_dir, "synthetic_spending_by_severity.png"), width = 900, height = 600, res = 110)
  boxplot(spending ~ severity, data = d, col = c("#C3E3E5","#8ABCBF","#468B91"),
          main = "Illustrative costs by severity group (synthetic)",
          xlab = "Simulated severity", ylab = "Simulated spending (CAD)", outline = FALSE)
  dev.off()
  invisible(list(subgroup = subgroup, sensitivity = sensitivity, spearman = spearman,
                 kruskal = kw, regression = regression, chi = chi))
}
