The guiding philosophy of angle is to avoid false diachomies whenever possible.
As a result Contrary to a popular mantra, there is often not "one and only one way to top things", instead all obvious ways to do things should be captured by the language.

One example is that we are [[agnostic]] to tabs vs spaces vs braces. The following are just preferences by the user  and or _linter_: 
`example:{field}`
```
example:
 field
```
```
example
  field
end
```

However in certain situations angle _is_ **opinionated**:

### significant white space and new lines:
In general whitespaces and newlines do carry semantics: 
newlines hint at block starts, block ends, and definitely end of expressions.
If one needs multiple expressions, these can be expressed by \