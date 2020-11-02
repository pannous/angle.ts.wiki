# Truthiness in angle
Angle stays close to python truthiness: 
```
nil==false
()==false
{}==false
[]==false
x==false  // if x in unbound/unset reference
{x}==false  // if x in unbound/unset reference
```
Pretty much everything else is truthy

This allows general natural usage of logic for ternary conditional operators:
`a and b or c` is absolutely identical to
`if a then b else c`
in fact `then` is just an alias for `and`,
`else` is just an alias for `or`.

If statements could thus be realized without any special internal logic. Only because we want to capture all different ways of writing if expressions is some special handling necessary. Search [testIf](https://github.com/pannous/wasp/search?q=testIf) function to see all variants.


