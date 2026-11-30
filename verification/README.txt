FES-MADM III — supplemental entropy verification

Scope: 50 bounded probability simplexes (S0–S4, X1–X10, alpha=0.60) reconstructed from reporting-precision Tables S1–S10 and S13b of the REVIEWED_ARTICLE Online Resource 1; three small bounded simplexes use reporting-precision probability endpoints from Table S20a. The script compares a direct reconstruction of the stated algorithms with SciPy SLSQP and HiGHS and enumerates vertices only for the three-alternative example. It does not rerun the R application or certify an exact global minimum for the 40-alternative cases. All entropy values are normalized by log2(N). Floating-point comparisons are not interval-arithmetic certificates.

Install dependencies: python -m pip install numpy scipy
Run from this directory: python verify_entropy_bounds.py
The included verification_inputs.json contains the reporting-precision numerical inputs extracted from the supplementary tables. No Word manuscript or supplement is required. The source Word file is not included in this archive.

Outputs: solver_comparison_50_cases.csv, worked_example_vertex_verification.csv, verification_summary.txt. Numerical differences can vary with platform and solver versions; the verification summary reports the tested environment.
