# Numerical and graphical reproduction

The public implementation consists of two R files: `code/FESMADMIII_App.R` and `code/FESMADMIII_Figures_Standalone.R`. Run commands from the extracted repository root. R 4.0 or later is required.

## Interactive study

Install the application dependencies listed in `code/README.md`, set `options(fes.application.library_only=FALSE)`, then Source `code/FESMADMIII_App.R` in RStudio. Load an original workbook from `data/` or an additional case workbook from `supplementary/results/App_Compatible_Inputs/`. The original workbooks include the retained draws in their `Simulation` worksheet; the application uses them for the original 10-criterion, 40-supplier cases when up to 1,000 draws are requested. Other inputs or larger draw counts can use a newly generated stream.

## Complete original S0-S4 study

The same application file also has a standard-R batch entry point for all original analyses, including the six membership levels, benchmarks, preference/representative/fusion specifications, normalization and radius sensitivity, performance perturbations, supplier-set experiments, information diagnostics, score/rank bounds and all 5,000 original simulation draws.

```bash
Rscript code/FESMADMIII_App.R --original .
```

Outputs are written to `results/reproduced/S0/` through `S4/`, preserving the archived reference workbooks. Use `--output path/to/results` to choose another destination. Add `--excel` to write the five result workbooks through `openxlsx`.

The tabular input representations include the original preference profiles and Settings. The files `S0_uniforms.bin.gz` through `S4_uniforms.bin.gz` contain the original stored uniforms: 1,000 rows, 410 columns, row-major ordering, little-endian 64-bit IEEE doubles. The first 400 columns encode the ten criterion rows by forty suppliers; the last ten encode importance draws. R reads these retained numerical values directly. Original Excel input workbooks remain available for interactive use.

From RStudio library mode, the equivalent entry point is `fes_run_original(root=".", export_excel=TRUE)`.

## Additional numerical experiments

The same application file provides a noninteractive entry point that recomputes the original reference representatives, affine-anchor sensitivity, shifted-ratio experiments, criterion decomposition, weight analysis, 100 independent disruptions, 20 conflicting cases with eight comparators, 25,000 random-weight comparisons, scenario reconstruction, decision examples and the three-supplier worked example.

For all numerical CSV outputs, using standard R only:

```bash
Rscript code/FESMADMIII_App.R --supplementary . --output results/reproduced_supplementary
```

To regenerate the 24 application-compatible workbooks and two consolidated workbooks as well, install the existing application dependency `openxlsx` and add `--excel`:

```bash
Rscript code/FESMADMIII_App.R --supplementary . --output results/reproduced_supplementary --excel
```

The commands above write new results under `results/reproduced_supplementary/`, preserving the supplied supplementary references. Choose another destination with `--output path/to/results`. Existing files at the chosen destination are replaced. Original input workbooks are never written by this workflow.

From RStudio, load the functions without starting the interactive interface, then execute the same workflow:

```r
options(fes.application.library_only=TRUE)
source("code/FESMADMIII_App.R", encoding="UTF-8")
fes_run_supplementary(root=".", output="results/reproduced_supplementary", export_excel=TRUE)
```

Restore `options(fes.application.library_only=FALSE)` before sourcing the application for interactive use.

## Numerical inputs and stochastic design

`supplementary/data/S0_*` through `S4_*` are full-precision tabular representations of the corresponding original Excel input matrices, orientations, declared importance values and anchors. Their criterion and supplier ordering is explicit. They allow the batch analysis to run using standard R without an Excel reader; the interactive application continues to read the Excel workbooks.

The additional stochastic experiments use complete, retained numerical draws supplied as compressed CSV input files. R reads these inputs and recalculates probabilities, entropy certificates, weights, scores, comparators and rank statistics. The input files contain draws and performance matrices, rather than stored model results.

| Input file in `supplementary/data/` | Specification |
| --- | --- |
| `Original_Reference_Weights.csv.gz` | 5,000 Dirichlet(1,...,1) vectors, 1,000 per original scenario; retained PCG64 design stream with seed 20261228 |
| `Independent_Design.csv.gz` | 40,000 cell records covering all 100 disruptions; independent U(0,1) severities and U(1,1.8) radius factors; retained PCG64 design stream with seed 20261229 |
| `Conflicting_Design.csv.gz` | 8,000 centre/radius records covering all twenty cases; five complementary oriented criterion pairs, independent U(0.15,0.85) centre draws and U(0.04,0.08) radii |
| `Conflicting_Reference_Weights.csv.gz` | 20,000 Dirichlet(1,...,1) vectors, 1,000 per conflicting case; input construction precedes each case's weights on the retained PCG64 stream with seed 20261230 |
| `S2_Feasible_Reversal_Inputs.csv`, `S2_Feasible_Reversal_Preferences.csv` | All 400 performances and ten importance values in the first retained S2 draw selecting S32; scores are recalculated and alpha-cut membership is checked |
| `Worked_Example_INPUT.csv` | Complete three-supplier, three-criterion input instance |

The recorded seeds identify the retained design streams. Calling R's `set.seed()` with those numbers does not regenerate the same streams; exact reproduction uses the complete supplied draws. Cases and draws are retained in their original order, without outcome-based filtering. The independent-shock prospective domain is constructed before evaluating cases: each original anchor is extended by 0.10 original anchor spans plus 0.8 times the largest original S0 radius for that criterion. S0 is recomputed on that domain.

The original historical scenario-generation seed is not documented. The disclosed algebraic transformations reconstruct S1-S4 from S0 and the recovered common severity factor; they establish numerical identities rather than historical provenance.

## Worked-example entropy extrema

The supplementary command also computes the complete three-supplier example. Its `Worked_Example/Entropy_Extrema.csv` reports the lower entropy certificate, exact minimum obtained by exhaustive vertex enumeration, feasible minimum-entropy candidate and exact bounded-simplex maximum. All values use the full-precision raw inputs, rather than probability endpoints rounded in a printed table. These are the numerical outputs for Online Resource 1, Table S19. No claim of an exact general forty-supplier entropy minimum is made.

## Constant-score comparator cases

In all twenty complementary-pair cases, CRITIC gives equal weights within each pair. The paired ideal and anti-ideal squared-distance contributions are equal, so CRITIC-TOPSIS closeness is 0.5 for every supplier. It supplies no discriminating ranking in this design. Differences at machine precision must not be interpreted as supplier orderings.

The supplementary comparator table therefore leaves the unique leader, Spearman correlation and Kendall correlation empty for those CRITIC-TOPSIS rows. These entries are undefined, not zero. The other seven comparator results and all FES-MADM III scores and rankings are retained. The supplementary evaluator applies a 1e-12 constant-score range tolerance before reporting comparator rank statistics. This correction supersedes the corresponding CRITIC-TOPSIS rank statistics in the earlier supplementary outputs.

## Figures 2-16

Source `code/FESMADMIII_Figures_Standalone.R` in RStudio to draw all fifteen figures. The script uses standard R and embedded numerical series; it does not rerun the model. Figure 1 is the separate methodological workflow diagram, supplied as its original image under `figures/`. Static PDF exports of Figures 2–16 are also included there.

```bash
Rscript code/FESMADMIII_Figures_Standalone.R fes_figures_2_16 pdf
```

`fes_plot(14)` displays a single figure. `fes_export(format="all", dpi=300)` exports fifteen PDFs, fifteen PNGs and fifteen SVGs; SVG requires Cairo support. The Figure 16 CRITIC-TOPSIS comparison is marked undefined for the constant-score design.

## Interpretation and version attribution

The experiments assess methodological consequences under declared synthetic inputs, preferences, anchors and sampling laws. Rank concordance does not establish empirical accuracy. Conditional simulation frequencies are not empirical success probabilities or fuzzy membership grades. Outer interval overlap alone establishes neither reversibility nor joint attainability of every enclosed rank. Computation uses floating-point arithmetic rather than directed-rounding interval arithmetic.

The complete R replication package, version 2.1.1, is archived at [10.5281/zenodo.25863973](https://doi.org/10.5281/zenodo.25863973). The version 2.0.0 DOI identifies the original archive only. Record the commit as well when using later repository changes.
