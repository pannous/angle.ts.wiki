### Things that could be better in Julia  

dot syntax https://github.com/JuliaLang/julia/issues/37993

Use objects to find functions, FFS
`julia> Dates.year(t)`
should be `t.year`

`include("lexer.jl")` => `include lexer.jl` or just `include lexer`