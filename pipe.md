The pipe operator chains function calls by passing the last result as argument to the next call:

```
2|square|root = root(square(2))
```

If the result is a [[multi-value]] or list, naturally it will be passed add list to the next function when applicable or otherwise via [[broadcast]].

Unfortunately the Natural Language repräsentations of such command chaining is a bit tricky and uses often ambiguous operator 'and' 'comma' and 'then￼':

wash and rinse the cup, then dry, polish and store it.

Ideally this can someday be parsed as

cup | wash | rinse | dry | polish | store
or
with cup: wash | rinse | dry | polish | store

It doesn't help that there is some ambiguity confusion about natural language and mathematical and | or.

See [[monad]] for abstract handling of optional types and extensions.

With [[significant whitespace]] one could also use the pipe operator to denote [[lambda]] functions but that is doubtful.