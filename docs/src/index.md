# MineralTrace.jl

**Which explicitly bounded fluid changes remain compatible with mineralogical evidence?**

MineralTrace is a Julia research package around the separately installed PHREEQC 3
command-line engine. It generates environmental candidates, runs explicit reactions,
checks accounting and retains compatible surrogate, incompatible and undetermined
outcomes. Its current discovery system is **Fluorite–Calcite**.

It is a research preview. Equilibrium increments are not observed crystallization
events, rates or geological ages. Multiple compatible candidates are retained;
no unique natural history is selected.

```@example start
using MineralTrace
study = load_discovery(example_path("discovery"))
length(generate_candidates(study).candidates)
```

This engine-free example validates a synthetic search grammar; it does not calculate
mineral reactions. See [Getting started](@ref) for the actual PHREEQC-backed run.

## Separate quality dimensions

Engine-reference agreement, chemical conservation, experimental agreement,
calibration independence, applicability, proxy compatibility and real chronology
are distinct. Current external calcite experiments challenge the model; no strict
path profile is qualified. See [Scientific boundaries](@ref).

## Software identity

- Julia import/package name: `MineralTrace`.
- Canonical repository name: `MineralTrace.jl`.
- UUID: `4155db2b-e1a4-4a3c-9d8f-7a93709c12b8` (unchanged).
- Code license: MIT; third-party materials retain their own terms.
- General registration is a separate process; repository naming is not certification.
