# DcinsideAnalysis.jl

Text-analysis layer for DCinside — keyword corpus collection, Kiwi morphological
analysis, and DataFrame/chart tooling. Built on top of `Dcinside.jl`.

## Submodules

- `Kiwi` — kiwipiepy morphological-analyzer wrapper (via PyCall)
- `Corpus` — keyword-based corpus collection (search_board → document → comments)
- `DcinsideDataFrames` — `DocumentIndex` iterable → `DataFrame` conversion
- `NameDict` — proper-noun dictionary parser (work/author entries)
- `Charts` — shared SVG bar-chart renderer for analysis notebooks

## Usage

```julia
using Dcinside, DcinsideAnalysis

api = Dcinside.API()
Kiwi.load_user_dict!(DcinsideAnalysis.base_dict_path())
df  = Corpus.collect(api, "genrenovel", ["나혼렙", "전독시"]; posts_per_keyword = 20)
```

## License

[MIT](LICENSE) — © 2026 rumor-thrower.
