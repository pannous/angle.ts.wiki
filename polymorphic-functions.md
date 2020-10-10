In dynamic languages you often find beasts such as:
```
function foo(x)
    if x is Int
        x + x
    elif x is Float
        x / 2.0
    elif x is String
        length(x)
    else
        1
    end
end
```
This is clearly unidiomatic and should be written as
```
bar of int = it + it
bar of float = it / 2.0
bar of string = its length
bar of any = 1 
```

This kind of overloading / polymorphism is called [[multiple dispatch]] if more arguments are involved