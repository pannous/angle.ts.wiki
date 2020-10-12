### Things that could be better in Julia  

dot syntax https://github.com/JuliaLang/julia/issues/37993

Use objects to find functions, FFS
```
using Dates
t=DateTime(2013,7,1,12)
Dates.year(t)
```
should be `t.year`

`include("lexer.jl")` => `include lexer.jl` or just `include lexer`