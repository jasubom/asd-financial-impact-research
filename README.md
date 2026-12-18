# Financial and Policy Impacts of Raising a Child with Autism Spectrum Disorder in Ontario

Statistical research at Western University (2025) exploring how financial costs, service accessibility, caregiving demands and public support intersect for Ontario households raising children with Autism Spectrum Disorder (ASD).

## My role

As a statistics researcher, I analyzed an existing survey dataset collected by researchers at King's University College at Western University. My work focused on quantitative data preparation, statistical modelling, exploratory and subgroup analysis, and interpretation of policy-relevant patterns. I also authored a faculty-supervised research report. I did not design or collect the original survey.

## Methodology

This shareable demonstration adapts analytical methods from the research workflow:

- Reproducible data validation, variable recoding, approximate spending-band conversion and handling of missing values.
- Spearman rank correlations and Kruskal–Wallis subgroup comparisons.
- Chi-square association testing, exploratory ANOVA and multivariable regression.
- Sensitivity analysis of assumptions used to recode spending ranges.
- Exploratory decision-tree classification with a held-out test subset (optional R package).
- Word-frequency exploration using invented comments.

## Selected research findings

The following are aggregate results from my original 2025 research report, **not** outputs from the synthetic demonstration:

| Study measure | Reported finding |
|---|---:|
| Families surveyed | 74 |
| Children represented | 84 |
| Average annual household income change | Approximately −CAD $6,700 |
| Median weekly spending | CAD $50 |
| Mean weekly spending | CAD $559 |
| Mean weekly spending after removing the highest 5% | CAD $286 |

The research identified widespread work and financial disruptions, a highly skewed spending distribution, and an association between reported severity and educational placement. Reported severity was not significantly associated with funding in the exploratory Spearman test (ρ = 0.143, p = 0.675).

**[Read the full aggregate research summary](research-summary.md)** for the research questions, additional statistical results, my contribution, and study limitations. The results were reported in the original paper and have not been independently re-estimated for this public edition; incomplete data and the small, voluntary sample limit interpretation.

## Run the demonstration

Install R (4.1 or newer). The core analysis uses base R; install **rpart** to enable the optional tree.

```r
install.packages("rpart")
```

From the repository directory:

```bash
Rscript run_demo.R
Rscript test_analysis.R
```

The demo generates synthetic household records and writes summary tables, test output, and a spending-by-severity visualization to an ignored `results/` directory.

## Structure

- `R/simulate.R`: generates fictional observations with a fixed random seed.
- `R/analysis.R`: recoding, descriptive and inferential analysis, modelling and plots.
- `run_demo.R`: end-to-end entry point.
- `test_analysis.R`: data and workflow smoke checks.

## Research confidentiality

This is a privacy-preserving public portfolio edition, not a release of the research dataset or paper. No real participant observations, original comments, identifying information, proprietary demographic benchmarks, survey instrument, or full unpublished paper are included. Only selected aggregate findings from the original research report appear above and in the separate research summary. All simulation inputs and outputs are artificial and must **not** be interpreted as actual evidence about Ontario families.

The methods are illustrated on synthetic data; correlations and associations are not causal, spending-band estimates depend on midpoint assumptions, and the tree is an exploratory example rather than a clinical or policy tool.
