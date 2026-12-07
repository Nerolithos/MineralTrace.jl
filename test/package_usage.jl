@testset "Installed package examples work outside the repository directory" begin
    mktempdir() do directory
        cd(directory) do
            @test "discovery" in available_examples()
            @test issorted(available_examples())
            @test example_path("discovery") == example_path("discovery.toml")
            @test isabspath(example_path("discovery"))
            @test isfile(example_path("discovery"))
            study = load_discovery(example_path("discovery"))
            @test length(generate_candidates(study).candidates) == 210
            @test isempty(readdir(directory)) # no hidden outputs or engine execution
            @test_throws ArgumentError example_path("../discovery.toml")
            @test_throws ArgumentError example_path("..\\discovery.toml")
            @test_throws ArgumentError example_path("not-a-bundled-example")
        end
    end
end
