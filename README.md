# Covariance-tempered projective resampling for multivariate responses

R code for the simulation study (Table 1) in Yeo and Yoo, "Covariance-tempered projective resampling for multivariate responses".

- `R/models.R`: Models 1-3
- `R/pr_sir.R`: the proposed method with SIR
- `run_simulation.R`: runs the simulation and writes `results/raw_results.csv`
- `make_table1.R`: computes Table 1 from `results/raw_results.csv`

Run the scripts from this folder. Only base R is needed.

    Rscript run_simulation.R
    Rscript make_table1.R

The full simulation takes about one hour on 4 cores. The results are already in `results/`, so `make_table1.R` can be run alone. For a shorter run, reduce `n_rep` in `run_simulation.R`; this overwrites `results/raw_results.csv`.

In the results, `alpha0`, `alpha0.5` and `alpha1` are the Original, Half-tempered and Full-tempered PR, and `Std` is the Original PR applied to the standardized responses.

Two numerical details: 1e-8 is added to the diagonal of the sample response covariance when alpha > 0, and a small random perturbation is added to the projected responses to break ties before slicing.
