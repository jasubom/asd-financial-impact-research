# From repository root: Rscript run_demo.R
source("R/simulate.R")
source("R/analysis.R")
d <- simulate_families()
results <- analysis(d)
print(results$subgroup)
cat("Synthetic demonstration complete. Outputs are in results/\n")
