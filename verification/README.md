
# Independent Entropy-Bound Verification

## FES-MADM III | Supplementary Computational Verification

**Department of Physics | Democritus University of Thrace (DUTH) | Greece**

---

## 1. Purpose and Scope

This directory provides supplementary numerical verification of the entropy-bound algorithms employed in the FES-MADM III framework, accompanying the manuscript:

**Scenario-based supplier ranking with interval entropy certificates: the FES-MADM III framework**

The verification examines the numerical agreement between the proposed computational routines and established constrained optimization methods.

## 2. Verification Methodology

The numerical assessment comprises:

- Sequential Least-Squares Programming (SLSQP) verification of the maximum Shannon entropy.
- HiGHS linear programming verification of the chord-based lower entropy certificate.
- Exhaustive vertex enumeration for the three-alternative worked example.

The assessment considers 50 criterion-specific bounded probability simplexes across five synthetic scenarios at alpha = 0.60, reconstructed from the reporting-precision supplementary inputs.

## 3. Computational Materials

| File | Description |
| --- | --- |
| [verify_entropy_bounds.py](verify_entropy_bounds.py) | Executable verification script |
| [verification_inputs.json](verification_inputs.json) | Self-contained numerical verification inputs |
| [solver_comparison_50_cases.csv](solver_comparison_50_cases.csv) | Independent constrained optimization results |
| [worked_example_vertex_verification.csv](worked_example_vertex_verification.csv) | Exhaustive vertex enumeration results |
| [verification_summary.txt](verification_summary.txt) | Numerical verification summary |
| [README.txt](README.txt) | Computational reproduction instructions |

## 4. Mathematical Interpretation

The verification preserves the distinction between:

- Exact maximum entropy over the bounded probability simplex.
- Certified lower bounds for minimum entropy.
- Feasible minimum-entropy candidates.
- Exact minimum entropy established by exhaustive vertex enumeration for the small worked example.

Verification of the linear lower certificate does not imply exact global minimization of Shannon entropy in the general case.

## 5. Scientific Reproducibility

The supplementary materials support independent numerical examination of the entropy-bound procedures described in Section 3.4.1 of the manuscript and Section S19 of Online Resource 1.

Detailed execution requirements and reproduction instructions are provided in `README.txt`.

## 6. Version and Scientific Archiving

These supplementary verification materials complement the existing FES-MADM III v2.0.0 computational release without modifying its mathematical formulation, core R implementation, reference datasets, or reported decision outcomes.

The original computational release remains permanently archived at:

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24664497.svg)](https://doi.org/10.5281/zenodo.24664497)

The additional verification materials are maintained separately within this GitHub directory.

## 7. License

The computational materials are distributed under the MIT License, consistent with the main repository.
