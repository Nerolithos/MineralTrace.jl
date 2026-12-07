# Actual Pkg consumer test: no checkout working-directory assumptions or PHREEQC required.
using Pkg
source = normpath(joinpath(@__DIR__, ".."))
mktempdir() do environment
    Pkg.activate(environment)
    Pkg.develop(PackageSpec(path=source))
    Pkg.instantiate()
    mktempdir() do workspace
        code = "using MineralTrace; @assert length(generate_candidates(load_discovery(example_path(\"discovery\"))).candidates)==210; println(\"Installed package smoke test passed\")"
        cd(workspace) do
            run(`$(Base.julia_cmd()) --startup-file=no --project=$environment -e $code`)
            isempty(readdir(workspace)) || error("Engine-free example wrote unexpected files")
        end
    end
end
