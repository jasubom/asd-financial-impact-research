# From repository root: Rscript test_analysis.R
source("R/simulate.R")
source("R/analysis.R")
stopifnot(identical(convert_spending(c("Nothing","1000-2000","Over 10000","Unknown")),
                    c(0, 1500, 12000, NA_real_)))
stopifnot(identical(simulate_families(), simulate_families()))
d <- simulate_families()
validate_data(d)
out <- tempfile("asd-demo-")
ans <- analysis(d, out)
stopifnot(nrow(ans$subgroup) == 3L, is.finite(ans$spearman$estimate),
          file.exists(file.path(out, "statistical_results.txt")),
          file.exists(file.path(out, "synthetic_spending_by_severity.png")))
unlink(out, recursive = TRUE)
cat("All synthetic-data smoke checks passed.\n")
