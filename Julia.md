### Things that could be better in Julia  

Types are note Covariant!
Point{Real} <: Point{Number} NOT!!
This leads to many GO like re-implementations!

`Pair{String,String} isa Pair == false`  WTF

dot syntax https://github.com/JuliaLang/julia/issues/37993

Use objects to find functions, FFS
```
using Dates
t=DateTime(2013,7,1,12)
Dates.year(t)
```
should be `t.year`

`include("lexer.jl")` => `include lexer.jl` or just `include lexer`