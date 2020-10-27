# open questions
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
for x of peter