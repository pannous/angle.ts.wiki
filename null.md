# Nullable Types and Typed Null.

null, nil, ø is a [[falsey]] keyword / constant, which can be avoided with [[optional]] [[typing]]

## Nullable Types
All types have an internal flag `nullable`. It makes the code behave like [[swift]], [[kotlin]] and [dart](https://medium.com/dartlang/why-nullable-types-7dd93c28c87a); avoiding the overly verbose Optional<>, Some<> Maybe … syntax of [[rust]] and haskell.

## Typed Null
It is important that (except in unsafe code) null is a keyword, not an object.

So `Person? may_be_missing = null;` is just syntactic sugar for `Person? may_be_missing = Person.null`.

In English we say John is a missing person, not John is a missing.

Instead of the [[swift]]y `if let x_found=maybe_x {}` syntax, Angle uses `if truthy {}` control flow analysis:

```
String? may_be_missing=some_func()
print(may_be_missing!.size) // unsafe
print(may_be_missing?.size) // unsafe
if may_be_missing {
   print(may_be_missing.size) // surely not missing
}
```

Conversely to test if an [[optional]] value `may_be_missing` is empty, check with
```
if may_be_missing empty {}
if may_be_missing absent {}
if may_be_missing missing {}
if not may_be_missing {} 
```

The [[empty]] keyword really checks missing or empty.
Todo: It is redundant to the [[truthiness]] check `if not may_be_missing {}`

In addition to the swift-like optionality operator '?'
`cat{name:string?}` angle has a [[required]] operator '!'
`cat{name:string!}` which is different to the default 
`cat{name:string}` in the sense that … <<todo>>

null types / typed nulls can be represented via [[smart pointers]].
