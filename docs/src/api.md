# API

These documented entry points are intended for package consumers. Expert raw-PHREEQC
input APIs execute trusted decks and may contain file-writing directives; they are
not an untrusted upload interface.

## Bundled examples

```@docs
available_examples
example_path
```

## Engine and study entry points

```@autodocs
Modules = [MineralTrace]
Private = false
Filter = object -> object !== available_examples && object !== example_path
```

Core workflow: `load_discovery` → `generate_candidates` → `discover_paths` → `report`.
Engine configuration: `PHREEQCConfig` → `environment_check`.

Additional established workflows include scanning, titration, explicit paths,
robustness and scientific applicability. Some existing public names have limited
inline docstrings; source-level schema validation and the repository guides define
their current research-preview contract. This page does not assert that every
exported expert helper is a stable API.
