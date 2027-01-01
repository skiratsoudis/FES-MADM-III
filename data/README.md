
# FES-MADM III | Scenario Input Datasets

## 1. Overview

This directory contains the structured input datasets supporting the revised Fuzzy Entropy–Synergy Multi-Attribute Decision-Making III (FES-MADM III) framework, accompanying the manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

The datasets provide the computational basis for the numerical evaluation, sensitivity analysis, methodological benchmarking, and conditional robustness assessment of the proposed framework.

---

## 2. Scenario Architecture

The numerical study comprises 40 illustrative supplier profiles (S01–S40), evaluated against 10 decision criteria (X1–X10) under five synthetic scenarios.

| Scenario | Description |
| --- | --- |
| S0 | Baseline |
| S1 | Inflation and Market Tightening |
| S2 | Cyber Procurement Disruption |
| S3 | Market Consolidation |
| S4 | Budget Tightening |

The scenarios represent controlled hypothetical operating conditions designed to examine the behavior of the decision framework under alternative input configurations.

---

## 3. Data Provenance and Scientific Scope

All supplied supplier profiles, performance matrices, uncertainty radii, preference parameters, and scenario configurations are synthetic illustrative inputs.

The datasets are not presented as verified observations of actual suppliers, procurement awards, or realized economic and operational disruptions.

The subjective preference parameters and fuzzy uncertainty radii constitute explicit modeling assumptions rather than empirically estimated quantities or elicited expert judgments.

The purpose of the datasets is to support transparent methodological evaluation and reproducible computational experimentation.

---

## 4. Workbook Architecture

Each Excel scenario workbook follows the structured input schema required by the revised computational application.

The mandatory worksheets are:

| Worksheet | Description |
| --- | --- |
| Criteria | Criterion identifiers, benefit or cost orientation, subjective preference centers and radii, and fixed normalization anchors. |
| Centers | Central performance values for all criteria and supplier profiles. |
| Radii | Nonnegative uncertainty radii defining the symmetric triangular fuzzy performance inputs. |
| Preferences | Alternative subjective criterion-importance profiles used in sensitivity analysis. |

Additional configuration worksheets, where supplied, specify computational settings and scenario-specific experimental parameters.

All criterion and supplier identifiers must remain consistent across the relevant worksheets.

---

## 5. Fuzzy Input Representation

Performance uncertainty is represented through symmetric triangular fuzzy numbers defined by central values and nonnegative uncertainty radii.

The corresponding alpha-cut intervals are evaluated over the reference membership grid:

0.00, 0.20, 0.40, 0.60, 0.80, 1.00.

The reference numerical specification uses alpha = 0.60.

The uncertainty radii are explicitly documented modeling assumptions. They should not be interpreted as statistically estimated confidence intervals.

---

## 6. Normalization Architecture

The revised reference implementation employs fixed-affine normalization for both benefit and cost criteria.

The normalization anchors supplied in the workbooks define the reference scaling domains and support consistent evaluation across the prescribed sensitivity experiments.

This specification avoids the near-zero singularity associated with inverse-ratio cost normalization.

Alternative normalization specifications are examined separately as part of the methodological sensitivity analysis.

---

## 7. Computational Use

The supplied datasets are intended for execution with:

`../code/FESMADMIII_App.R`

To reproduce the reference numerical study:

1. Launch the FES-MADM III application in RStudio.
2. Select one scenario workbook.
3. Set the membership level to alpha = 0.60.
4. Set the number of simulation draws to 1,000.
5. Preserve the supplied scenario-specific configuration and random-seed settings.
6. Execute the computational analysis.
7. Export the corresponding result workbook.
8. Repeat the procedure for all five scenarios.

The reference computational outputs are provided in the repository's `results/` directory.

---

## 8. Input Integrity and Reproducibility

Users introducing alternative datasets should preserve:

- The mandatory worksheet names.
- The prescribed column headings.
- Consistent criterion and supplier identifiers.
- Valid benefit and cost orientations.
- Finite numerical performance values.
- Nonnegative uncertainty radii.
- Valid subjective preference parameters.
- Consistent normalization anchors.
- Explicit simulation settings.

Original scenario workbooks should remain unchanged when reproducing the reported numerical study.

Any modifications should be performed on separate copies and documented to distinguish reference calculations from alternative experiments.

---

## 9. Interpretation and Limitations

The supplied datasets support methodological assessment rather than empirical validation of procurement outcomes.

Scenario-conditioned rankings, entropy certificates, score and rank enclosures, and simulated rank-acceptability measures must be interpreted within the corresponding modeling assumptions.

Application to actual procurement decisions requires independently validated performance measurements, documented data provenance, justified preference parameters, and appropriate operational constraints.

---

## 10. Scientific Attribution

These datasets form part of the computational reproducibility package of the FES-MADM III framework, developed within the research programme on information-theoretic multicriteria decision analytics at the Department of Physics, Democritus University of Thrace, Greece.

For citation instructions and version-specific archival information, consult the main repository documentation and the corresponding Zenodo record.


## Additional numerical design inputs

Complete supplementary design inputs, including full-precision tabular representations of the original matrices and retained stochastic draws, are supplied under `supplementary/data/`. See the [reproduction guide](../docs/Reproduction_Guide.md) for their specifications and the integrated R execution commands. Original Excel workbooks in this directory retain their original values and format.
