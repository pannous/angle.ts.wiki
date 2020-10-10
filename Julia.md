### Things that could be better in Julia  

Use objects to find functions, FFS
`julia> Dates.year(t)`
`2014`
should be `t.year`

`include("lexer.jl")` => `include lexer.jl` or just `include lexer`