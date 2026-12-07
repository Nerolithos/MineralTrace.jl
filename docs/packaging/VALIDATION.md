# Package-convention checks — 2026-12-07

Local checks used Julia 1.10.10 on macOS ARM64 and an isolated Julia depot.

| Check | Result |
| --- | --- |
| `Pkg.resolve(); Pkg.test()` | Passed: 546 assertions, 15 test sets |
| Separate environment and empty-working-directory consumer smoke test | Passed |
| `Pkg.add(url=...)` from a temporary Git source snapshot, followed by usage from an empty directory | Passed |
| Published GitHub URL installation after repository rename and push | Passed |
| Documenter build, doctests and executable example | Passed |
| Real PHREEQC integration suite | Passed: 1,761 assertions, 33 test sets |
| Cross-study Python checks | Passed: 8 tests |
| Workflow/template YAML parsing | Passed |
| Added-line whitespace check | Passed |

See adjacent text logs. These are local results, not a claim that hosted GitHub
Actions jobs have run. The configured Linux/macOS and newer-Julia matrix still
requires actual hosted execution after publication.

The integration build uses official PHREEQC 3.8.6-17100 source and database, checked
against the SHA-256 values in `scripts/install_reference_engine.py`. A newly
compiled executable has a different fingerprint from the archived v0.8.1 engine.
The historical freeze guard correctly rejected that binary; original frozen
source/data hashes were verified independently. This is not an exact-binary
rerun of the frozen endpoint experiment. No experimental validation status changed.

Integration tests regenerate five tracked comparison summaries. Those five files
were restored to and checked against their original HEAD bytes after the run.
Existing release archives and the previous release-builder work were left alone.

Repository renaming and General registration are separate remote operations.
Neither is certified by these local tests.
