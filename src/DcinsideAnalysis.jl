"""
    DcinsideAnalysis

genrenovel 갤러리 텍스트 분석용 재사용 레이어.
실험(experiments/)에서 공통으로 쓰이는 인프라를 모은 패키지.

서브모듈:
- [`Kiwi`](@ref)               — kiwipiepy 형태소 분석기 래퍼 (PyCall)
- [`Corpus`](@ref)             — 키워드 기반 코퍼스 수집 (search_board → document → comments)
- [`DcinsideDataFrames`](@ref) — DocumentIndex 이터러블 → DataFrame 변환
- [`Charts`](@ref)             — 실험 노트북 공통 SVG 막대 차트 렌더러

# 사용 예
```julia
using Dcinside, DcinsideAnalysis

api = Dcinside.API()
Kiwi.load_user_dict!(DcinsideAnalysis.base_dict_path())
df  = Corpus.collect(api, "genrenovel", ["나혼렙", "전독시"]; posts_per_keyword=20)
```
"""
module DcinsideAnalysis

include("Kiwi.jl")
include("Corpus.jl")
include("DcinsideDataFrames.jl")
include("NameDict.jl")
include("Charts.jl")

using .Kiwi, .Corpus, .DcinsideDataFrames, .NameDict, .Charts

export Kiwi, Corpus, DcinsideDataFrames, NameDict, Charts

"""
    base_dict_path() -> String

패키지에 동봉된 `dict/base.dict` 고유명사 사전의 절대 경로.
설치 위치와 무관하게 동작한다.
"""
base_dict_path() = normpath(joinpath(pkgdir(@__MODULE__), "dict", "base.dict"))

end # module DcinsideAnalysis
