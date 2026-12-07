# Contributing to MineralTrace.jl

Contributions that make explicit, reproducible mineral–fluid studies easier to use
and review are welcome. Prefer a small reproducible issue and focused changes.

## Develop and test

```sh
git clone https://github.com/Nerolithos/MineralTrace.jl.git
cd MineralTrace.jl
julia --project=. -e 'using Pkg; Pkg.instantiate(); Pkg.test()'
julia --startup-file=no scripts/package_smoke.jl
python3 test/cross_study.py
```

Core package tests need no PHREEQC installation. Their process-failure fixtures use
a POSIX shell; native Windows testing is not currently claimed. Actual engine checks
are separate:

```sh
export PHREEQC_EXECUTABLE=/absolute/path/to/phreeqc
export PHREEQC_DATABASE=/absolute/path/to/phreeqc.dat
MINERALTRACE_INTEGRATION=1 julia --project=. test/runtests.jl
```

Use the fixed official reference version for version-matched engine tests. A fresh
binary can have a different SHA-256 from the frozen v0.8.1 executable; rejection by
that exact freeze guard is expected and is not permission to update its receipt.
The frozen endpoint prediction itself is not rerun as a newly qualified holdout.

## Scientific review

Keep original observations, source hashes, primary documents and frozen runtimes
unchanged. Distinguish engine agreement, conservation, empirical agreement,
calibration independence, applicability and proxy compatibility. Do not fit away
known discrepancies or equate an equilibrium increment with crystallization time.
Report failed or skipped checks honestly; do not relax tolerances to obtain green CI.

## Documentation

```sh
julia --project=docs -e 'using Pkg; Pkg.develop(PackageSpec(path=pwd())); Pkg.instantiate()'
julia --project=docs docs/make.jl
```

The documentation workflow builds downloadable HTML and runs engine-free doctests.
GitHub Pages publication is not configured or claimed merely because a Documenter
build succeeds. See docs/PACKAGE_CONVENTIONS.md for registration and release steps.

## API and compatibility

This is pre-1.0 research software. Keep package UUID/name stable, document breaking
changes and preserve existing CLI/configuration/archive behavior. New examples must
state input provenance and units. Public raw-deck APIs are for trusted PHREEQC input;
never treat arbitrary engine decks as a safe upload format.
