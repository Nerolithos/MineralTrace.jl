"""
    available_examples() -> Vector{String}

Return the names of the bundled, explicitly synthetic TOML examples. Reading or
validating an example does not require PHREEQC. Do not edit files inside an
installed package; copy a configuration before changing it.

# Examples
```jldoctest
julia> "discovery" in available_examples()
true
```
"""
function available_examples()
    directory = normpath(joinpath(@__DIR__, "..", "examples"))
    sort!([splitext(name)[1] for name in readdir(directory) if endswith(name, ".toml")])
end

"""
    example_path(name::AbstractString) -> String

Locate a bundled example from any working directory, including after installation
with `Pkg.add(url=...)`. Both `"discovery"` and `"discovery.toml"` are accepted.
Unknown names and directory paths raise `ArgumentError`. The returned file is
read-only package data, not a writable study workspace.

# Examples
```jldoctest
julia> study = load_discovery(example_path("discovery"));

julia> length(generate_candidates(study).candidates)
210
```

To run the same study with a separately installed PHREEQC engine, configure
[`PHREEQCConfig`](@ref), then call [`discover_paths`](@ref).
"""
function example_path(name::AbstractString)
    basename(name) == name && !occursin('\\', name) ||
        throw(ArgumentError("Use a bundled example name, not a filesystem path"))
    stem = endswith(name, ".toml") ? first(splitext(name)) : String(name)
    stem in available_examples() || throw(ArgumentError(
        "Unknown example: $name. Available names: $(join(available_examples(), ", "))"))
    normpath(joinpath(@__DIR__, "..", "examples", stem * ".toml"))
end
