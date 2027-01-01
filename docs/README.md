# FES-MADM III documentation

**R replication package, version 2.1.1**

Computational materials for **“Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework”** and **Online Resource 1**.

## Documentation map

| Document | Purpose |
| --- | --- |
| [Reproduction_Guide.md](Reproduction_Guide.md) | RStudio and command-line execution, retained stochastic inputs, output locations, worked-example calculations and plotting. |
| [Experiment_Map.md](Experiment_Map.md) | Connections between numerical experiments, manuscript locations and output files. |
| [Methodology_Summary_v2_1_0.md](Methodology_Summary_v2_1_0.md) | Methodological summary supplied with the current computational materials; the filename retains its earlier version suffix. |
| [Methodology_Summary.md](Methodology_Summary.md) | Companion methodological overview. |
| [Release_Notes.md](Release_Notes.md) | Version history and computational changes. |
| [Application guide](../code/README.md) | Interactive application, dependencies, batch workflows, plots and exports. |
| [Input guide](../data/README.md) | Original scenario workbooks, input schema and synthetic provenance. |
| [Results guide](../results/README.md) | Original references, supplementary outputs and interpretation. |
| [Supplementary materials](../supplementary/README.md) | Additional design inputs, numerical results and case workbooks. |

## Reproduction workflow

Execute commands from the **repository root**. Complete original-study replay and supplementary analyses use the same mathematical engine in `code/FESMADMIII_App.R`. Standard R suffices for CSV execution; `openxlsx` is required for Excel export.

```bash
Rscript code/FESMADMIII_App.R --original . --output results/reproduced --excel
Rscript code/FESMADMIII_App.R --supplementary . --output results/reproduced_supplementary --excel
```

The original workbooks and compressed numerical inputs retain the original simulation draws. Recorded seeds identify the design streams; assigning the same integer to a different generator is not a substitute for replaying the retained values.

## Figures

`code/FESMADMIII_Figures_Standalone.R` renders **Figures 2–16**, including the anchor-domain, S21–S32 decomposition and conflicting-criterion analyses. It uses embedded numerical series and does not rerun the model. Figure 1 is the separate workflow diagram in `figures/`.

```bash
Rscript code/FESMADMIII_Figures_Standalone.R fes_figures_2_16 pdf
```

## Scientific interpretation

The study is methodological and uses synthetic supplier profiles, assumed preferences and radii, and constructed scenario magnitudes. Representative rankings, conservative ordering guarantees and conditional simulation frequencies address different questions. Rank agreement does not establish selection accuracy; overlap of outer bounds alone establishes neither reversibility nor joint attainability of the enclosed ranks.

In the complementary-pair benchmark, CRITIC–TOPSIS has constant closeness of 0.5. Its unique leader and rank correlations are undefined, not zero. The original S0–S4 comparator results remain separately reported.

## Archival citation

The complete R replication package, version 2.1.1, is archived at [10.5281/zenodo.25863973](https://doi.org/10.5281/zenodo.25863973). The version 2.0.0 DOI identifies the original archive only. Record the commit as well when using later repository changes.

See the [main README](../README.md), [CITATION.cff](../CITATION.cff) and [MIT License](../LICENSE) for citation metadata and licensing.
