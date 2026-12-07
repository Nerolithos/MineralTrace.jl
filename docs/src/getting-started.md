# Getting started

## Install the Julia package

Until General registration is completed, install from the repository URL:

```julia
using Pkg
Pkg.add(url="https://github.com/Nerolithos/MineralTrace.jl")
using MineralTrace
```

Do not use `Pkg.add("MineralTrace")` as an instruction until a version has actually
been accepted into General. For a local checkout during development, use
`Pkg.develop(path="/absolute/path/to/MineralTrace.jl")` in your own project.

## Explore an example without an external engine

```@example enumeration
using MineralTrace
available_examples()
study = load_discovery(example_path("discovery"))
generated = generate_candidates(study)
length(generated.candidates)
```

Bundled examples explicitly identify their chemistry, ranges and textural constraints
as synthetic assumptions. They are not natural-specimen measurements. Files returned
by `example_path` belong to an installed package; copy before editing.

## Run actual chemistry

Install the [USGS PHREEQC 3 CLI](https://www.usgs.gov/software/phreeqc-version-3)
and an official database separately. Loading MineralTrace and enumerating candidates
never downloads an executable, guesses a database or modifies ion totals.

```julia
using MineralTrace
config = PHREEQCConfig(
    executable="/absolute/path/to/phreeqc",
    database="/absolute/path/to/phreeqc.dat",
)
environment_check(config)
study = load_discovery(example_path("discovery"))
result = discover_paths(study, config; root="my-results")
report(result)  # returns the standalone HTML report path
```

The engine/database identity affects results. Exact historical reproduction uses
PHREEQC 3.8.6-17100 and the archived database fingerprints; an arbitrary newer
engine is not automatically equivalent.

## CLI and local graphical workbench

For the repository scripts, frontend and full developer workflow, clone the source:

```sh
git clone https://github.com/Nerolithos/MineralTrace.jl.git
cd MineralTrace.jl
julia --project=. scripts/discover.jl examples/discovery.toml results
```

Set `PHREEQC_EXECUTABLE` and `PHREEQC_DATABASE` before using the CLI. The optional
local React/TypeScript interface additionally needs Python 3.11+ and Node.js/npm:

```sh
npm ci --prefix workbench
npm run build --prefix workbench
python3 scripts/workbench_server.py
```

Open `http://127.0.0.1:8765`. This service is loopback-only and is not a public
multi-user server. The Julia package itself does not depend on React, Python or Node.

## Reproduce

Keep a complete discovery export, including source and database snapshots. Within
that folder, run `julia --project=. reproduce.jl` with the matching external engine.
Frozen experiment receipts remain immutable; rebuilding an engine can change its
binary fingerprint even at the same software version.
