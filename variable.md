A scoped variable is a key in the current [[object]] [[map]].
There are subtle differences between [[constant]] variable declarations and [[mutating]] variable assignments.
In a creating constructor scope, symbols are assumed to be newly defined:

```
{a:3}
```
Here a is freshly created. If it exists in an outer scope
```
{
 a:4
 b:{a:5}
}
```
these two instances of symbol 'a' exist independently side-by-side.
they can naturally be accessed by it.a (==4) and it.b.a (==5)

sub scopes have access to parent variables:
```
{
 c:4
 b:{a:c}
}
it.b.a==4
it.b.c==4
```
ideally future IDEs offer support for different layout of those inherited properties in auto completion:
integrate parent properties alphabetically or separate by degree of inheritance.