using Documenter, MineralTrace

DocMeta.setdocmeta!(MineralTrace, :DocTestSetup, :(using MineralTrace); recursive=true)
makedocs(
    modules=[MineralTrace],
    sitename="MineralTrace.jl",
    authors="Andyson (Ji'an) ZHU",
    checkdocs=:none, # Existing expert APIs are documented progressively; no invented API guarantees.
    doctest=true,
    remotes=nothing, # Also builds from a source archive without Git history.
    format=Documenter.HTML(prettyurls=get(ENV,"CI","false")=="true",
                          edit_link="main",
                          repolink="https://github.com/Nerolithos/MineralTrace.jl"),
    pages=["Home"=>"index.md", "Getting started"=>"getting-started.md",
           "Scientific boundaries"=>"science.md", "API"=>"api.md",
           "Contributing"=>"contributing.md"],
)
