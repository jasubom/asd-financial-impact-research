# Research summary: Financial and policy impacts of raising a child with ASD in Ontario

**Onamma Jasmine Uboma · Western University · 2025**

This is a curated, aggregate-only summary of my original faculty-supervised research report, *Financial and Policy Impacts of Raising a Child with Autism Spectrum Disorder in Ontario*. It is separate from the synthetic demonstration code in this repository.

## Research questions

1. How do autism-related benefits and services relate to household financial outcomes?
2. What financial and caregiving indicators help characterize family adaptation?
3. What barriers affect access to responsive and adequate support?

## Data and my contribution

The underlying survey was administered independently by researchers at King's University College at Western University in 2025. It included 74 Ontario families representing 84 children. I prepared and analyzed the existing dataset, explored a severity proxy constructed from child-level indicators, applied descriptive and inferential statistical methods, interpreted the findings, and authored the research report. I did not design or administer the survey.

The analysis used descriptive statistics, Spearman rank correlations, Kruskal–Wallis group comparisons, chi-square association tests, and exploratory decision-tree modelling. The decision tree assessed how combinations of developmental and caregiving indicators related to reported severity; it was not a clinical diagnostic model.

## Selected findings from the report

| Indicator | Reported result | Interpretation |
|---|---:|---|
| Average annual household income change | Approximately −CAD $6,700 | Employment disruption and forgone earnings were recurring themes in the sample. |
| Median weekly spending | CAD $50 | The spending distribution was highly skewed. |
| Mean weekly spending | CAD $559 | A small number of high-spending responses substantially affected the mean. |
| Mean weekly spending after excluding the highest 5% | CAD $286 | Sensitivity analysis showed why robust summaries matter. |
| Exact benefit amounts reported | 31 of 74 families | Financial disclosure gaps limited the funding analysis. |

### Inferential analysis

| Association | Method | Reported result |
|---|---|---|
| Reported severity and household debt | Spearman correlation | ρ = −0.604; p = 0.049 |
| Reported severity and public funding | Spearman correlation | ρ = 0.143; p = 0.675 |
| Funding and debt | Spearman correlation | ρ = 0.51; p = 0.111 |
| Parental age across severity groups | Kruskal–Wallis | p = 0.078 |
| Reported severity and educational placement | Chi-square | Reported p < 0.001 |

These are **exploratory results reported in the 2025 paper**, not results recalculated from the public synthetic data. The number of usable observations varies by outcome; the report does not consistently give per-test denominators, degrees of freedom, or multiple-comparison adjustments. The near-threshold debt result should therefore be treated cautiously, and non-significant associations do not establish the absence of a relationship. The reported education association is not an out-of-sample classification accuracy measure, and the underlying contingency table is not released here.

### Policy interpretation

- Employment disruption and out-of-pocket costs were widespread in the sample.
- The analysis found that reported severity was associated with educational placement but did not consistently explain financial outcomes.
- Financial pressures and barriers to services appeared across severity categories. The report raised the possibility that funding eligibility and service accessibility may contribute to unmet household needs.
- Future research would benefit from more complete expenditure and funding records, broader geographic representation, and longitudinal follow-up.

## Limitations

The small, voluntary, self-reported sample is not necessarily representative of all Ontario families. Missing financial responses limit the strength of inferences, and reported severity may reflect caregiver interpretation rather than a standardized clinical assessment. The analyses are observational and exploratory; they cannot identify causal policy effects.

## Privacy and reproducibility

This page shares selected broad aggregate statistics only. The full paper, raw survey records, participant quotations, fine-grained subgroup tables, survey instrument, exact decision-tree rules, and licensed demographic benchmarks are not included. The runnable demonstration uses independent fictitious data and **does not reproduce the reported study estimates**.

**Source:** Uboma, O. J. (2025). *Financial and Policy Impacts of Raising a Child with Autism Spectrum Disorder in Ontario*. Unpublished faculty-supervised research report, Western University.
