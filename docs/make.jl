using TNRKit
using Documenter
using DocumenterCitations

bibpath = joinpath(@__DIR__, "src", "assets", "tnrkit.bib")
bib = CitationBibliography(bibpath; style = :authoryear)

makedocs(;
    sitename = "TNRKit.jl",
    pages = [
        "Home" => "index.md"
        "Tutorials" => [
            "Intro to TNR" => "tutorials/trg/index.md",
            "The TNR Zoo" => "tutorials/tnr/index.md",
            "Extracting Physics" => "tutorials/extracting-physics/index.md",
            "Custom Models" => "tutorials/custom-models/index.md",
        ]
        "Library" => "lib/lib.md"
        "Quantum 1+1D" => "quantum_1D.md"
        "CFT Data" => "cft.md"
        "Finalizers" => "finalizers.md"
        "References" => "references.md"
    ],
    plugins = [bib]
)

deploydocs(; repo = "github.com/QuantumKitHub/TNRKit.jl.git", push_preview = true)
