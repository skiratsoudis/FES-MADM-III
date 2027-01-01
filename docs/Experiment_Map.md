# Experiment and output map

| Analysis | Manuscript location | Principal output files in `supplementary/results/` |
| --- | --- | --- |
| Complete original study | Sections 4-5; original Tables 4-19 and Online Resource 1, S1-S18 | Original replay outputs under `results/reproduced/S0/` through `S4/`; input, preference, setting and retained uniform records under `supplementary/data/` |
| Worked-example entropy extrema | Section 4.5; Online Resource 1, Table S19 | `Worked_Example/Entropy_Extrema.csv` and complete worked-example outputs |
| Original scenario rules | Section 4.3.1; Online Resource 1, S21 | `Recovered_Severity.csv`, `Recovered_Centre_Formula.csv`, `reconstructed_originals/` |
| Shifted-ratio normalization | Section 5.6.1; Figure 10 | `Shifted_Ratio.csv` |
| S21–S32 criterion decomposition | Section 5.5.1; Table 15; Figure 15 | `S21_S32_Decomposition.csv`, `Weight_Amplification.csv` |
| Anchor-domain sensitivity | Section 5.9.1; Table 21; Figure 14 | `Anchor_Sensitivity.csv` |
| Independently assigned disruptions | Section 5.9.2; Online Resource 1, S22–S23 | `Independent_Shocks.csv`, `Independent_Shock_Reference.csv`, `App_Compatible_Inputs/U001_INPUT.xlsx`–`U004_INPUT.xlsx` |
| Random-weight reference | Section 5.9.3; Figure 16; Online Resource 1, Table S23a | `Random_Weight_Null.csv`, `Conflict_Random_Weights.csv` |
| Conflicting-criterion comparators | Section 5.9.3; Table 22; Figure 16; Online Resource 1, Table S23b | `Conflict_Benchmarks.csv`, `Conflict_Scores.csv`, `Conflict_Correlations.csv`, `App_Compatible_Inputs/C01_INPUT.xlsx`–`C20_INPUT.xlsx` |
| Point-selection differences | Section 5.9.4; Table 23 | `Conflict_Scores.csv`, `Crisp_Interval_Decision.csv` |
| Certification policy and feasible reversal | Section 5.9.4; Online Resource 1, S24 | `Decision_Rule_Example.csv`, `S2_Feasible_Reversal_Inputs.csv`, `S2_Feasible_Reversal_Preferences.csv`, `S2_Feasible_Reversal_Scores.csv` |
| Declared and integrated weights | Section 5.2.1; Online Resource 1, Table S23c | `Weight_Amplification.csv` |

The methodological Figure 1 is supplied separately under `figures/`; its original image is retained. All Figures 2–16 are reproduced by `code/FESMADMIII_Figures_Standalone.R`. Numerical analyses are recomputed by `fes_run_supplementary()` in `code/FESMADMIII_App.R` using the complete retained input records in `supplementary/data/`. Original workbooks remain in `data/` and `results/`. The methodological comparison in Table 20 is descriptive and has no separate numerical experiment.

The CRITIC-TOPSIS entries in Table 22 require the constant-score interpretation documented in [Reproduction_Guide.md](Reproduction_Guide.md): its rank correlations are undefined for all twenty complementary-pair cases. The current `Conflict_Benchmarks.csv` records empty leader and correlation cells for those rows.
