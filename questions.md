# open questions

### gap filling
[[gap filling ]] is probably a [[bad]] idea
What is the point of providing arguments, when unbound external symbols are resolved anyways?
```
f y:= y*y+v
f(y=2,v=3) # 7
y=2,v=3;f() # 7
```



### [[be]] vs [[is]] [[assignment]]
`square = x*x` # error: unknown symbol x OR treat as [[:=]]

## [[binding]] of 'in' [[operator]]

[[indexing]] operators '#' 'in' and 'of'` [bind](precedence) tightly, so 
 
`1 + 1 in {1:2} == 1 + {1:2}['1'] == 1+2`
TODO: REALLY ?
`1 + 1 in {1:3} == (1+1) in {1:3} == false`
Solution: compiler error: mixing evalutations needs [[grouping]]

## early operator notation or late expression evalutation
`a{x:1} != a {x:1}` but {x:1} becomes child of a  
`a{x:1} == a:{x:1}` ?

## fundamental data type
we found that lisp lacked the builtin map primitive, all map implementations feel like second class citizens.
we found that triple stores rarely lacks support for n-tuples like "yesterday the green cat jumped over the black fence".
Even mixing attributes and properties begs the question:
How to coherently combine these concepts, especially when iterating.
let's say we have Peter={ funny, smart, wife=Jule}
when we iterate over peter, how to make sure that the value of wife is not overlooked?
should we support error prone js iteration?
The attributes funny, smart can act both as keys and values:
* Peter[0] == funny
* Peter[funny]=true
the first variant seems not natural and thus should receive a special syntax.
``for each index in peter``
the other one should be default:

`for each property in peter`
`for each key in peter`
`for each value in peter` sic!!
`for each attribute in peter`
`for each field in peter`

`for each property of peter`
`for each key of peter`
`for each value of peter` sic!!
`for each attribute of peter`
`for each field of peter`

or, consistent with java script: just
`for x of peter`

That sounds like a solution to the mixed iteration problem: Using js `for i in xs ` yields a compiler warning or error: "iteration over index needs special qualifier, did you mean:  
1. for index i of xs
1. for property x in xs ==
1. for x of xs

The seemingly harmless variants  
1. for key, value in xs
1. for key k in xs

still beg the question if the key of attributes is its index or itself:  
* Peter[funny]=true
* Peter[0] == funny  
solution: the last case only arises with
```for index i,v of xs``` 
in which case even the index of _wife_ is returned as a number (3)

## suffix function operator precedence
[[Todo]] : do [[function]]s and their corresponding suffix [[operator]]s have the same precedence? I.e. does  
`square 1+2 == 1+2 squared`  
`square 1+2 == 1 + (2 squared)` ?