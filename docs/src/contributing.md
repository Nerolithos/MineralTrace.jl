# Contributing

Start with a small, reproducible problem and state whether it concerns installation,
engine behavior, chemical accounting, experimental comparison or scientific interpretation.

1. Use a local development checkout and `Pkg.develop(path=...)`.
2. Run `Pkg.test("MineralTrace")` for engine-free checks.
3. Configure the fixed PHREEQC engine/database before integration tests.
4. Keep original observations, archived sources and frozen receipts unchanged.
5. Include explicit units, unknown values and the relevant software/database identity.
6. Never change parameters or tolerances merely to hide an experimental discrepancy.

The repository-level `CONTRIBUTING.md` describes the test commands and review scope.
For security-sensitive reports, avoid publishing secrets or untrusted engine decks
in public issues. No private security response SLA is promised by this research project.
