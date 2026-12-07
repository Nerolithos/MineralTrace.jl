# Julia Package Conventions and Registration Readiness

MineralTrace is a Julia research package for generating and screening bounded
mineral–fluid mechanism hypotheses. Its usefulness does not require a claim of
general experimental validation or reconstruction of actual crystallization time.

## Names and installation

The canonical repository is `Nerolithos/MineralTrace.jl`. The Julia package
and module remain `MineralTrace`, and the existing UUID is preserved. The `.jl`
suffix belongs to the repository name, not to `name` in `Project.toml` or to
`using MineralTrace`.

Until General registration is accepted, use the repository URL installation shown
in the README. `Pkg.add("MineralTrace")` is not advertised as an available registry
installation. Renaming a repository does not register a Julia package.

## Conventions adopted

- Standard `Project.toml`, `src/MineralTrace.jl`, `test/runtests.jl` layout, explicit
  Julia/dependency compatibility, and a stable package UUID
- Bundled examples accessible through `example_path` outside the checkout directory
- Independent package-consumer smoke test, ordinary tests, and separate real-engine
  integration workflow
- Documenter documentation and executable doctests, built as a CI artifact
- Contribution guide, issue/PR templates, citation metadata, and TagBot workflow
- Explicit external PHREEQC setup; package import does not download software

The root `Manifest.toml` remains because existing reproducibility exporters depend
on it. Consumers resolve the package's declared dependencies in their own
environment. Documentation has its own environment; generated documentation and
its local manifest are ignored. No hosted documentation site is claimed yet.

The source is marked `0.8.3-DEV` while these packaging changes are under development.
Historical v0.8.2 release archives and frozen experimental inputs are not rewritten.
Fresh engine builds record their own executable identity and do not satisfy a
historical exact-binary receipt merely because their source version matches.

## Before requesting General registration

1. Repository rename and local remote update: completed on 2026-12-07
2. Publish these changes and obtain actual successful hosted CI runs
3. Check current registry naming/similarity requirements and package-name availability
4. Choose a normal release version without a prerelease suffix, and review API/docs
5. Review license coverage and installability from a clean environment
6. Configure Registrator and submit a registration request against the reviewed commit
7. Let TagBot create the corresponding tag/release after registration

The TagBot workflow alone neither requests nor guarantees registration. Registration
is a distribution mechanism, not scientific certification. No new app installation
or registry submission is performed by this packaging change.

## Community references

- [Pkg: Creating Packages](https://pkgdocs.julialang.org/v1/creating-packages/)
- [PkgTemplates](https://juliaci.github.io/PkgTemplates.jl/stable/)
- [General registry contribution guide](https://github.com/JuliaRegistries/General/blob/master/README.md)
- [RegistryCI automatic merging guidelines](https://juliaregistries.github.io/RegistryCI.jl/stable/guidelines/)
- [Documenter guide](https://documenter.juliadocs.org/stable/man/guide/)
- [TagBot](https://github.com/JuliaRegistries/TagBot)
- [GeoStats.jl: an established geoscience Julia package](https://github.com/JuliaEarth/GeoStats.jl)

The established pattern is to make installation, examples, documentation, testing,
and scientific scope easy to inspect. Badges should link to real status or source,
and must not stand in for experimental evidence.
