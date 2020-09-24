In dynamic languages you often find beasts such as:
```
function foo(x)
    if x isa Int
        x + x
    elseif x isa Float64
        x / 2.0
    elseif x isa String
        length(x)
    else
        1
    end
end
```
This is clearly unidiomatic and should be written as
```
bar(x::Int) = x + x
bar(x::Float64) = x / 2.0
bar(x::String) = length(x)
bar(x) = 1 # or bar(x::Any), to be explicit
```