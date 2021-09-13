Functions group externally square 1 + 2 == square(1 + 2) VS √4+5=√(4)+5
Operators group tighter than functions 

Functions expect their arguments on the right hand side  
Suffix operators expect their arguments on the left-hand side e.g. ²=square `x²`  
Infix operators expect their arguments on both side: `x+y` `x*y` ...  
Prefix operators expect their arguments on the right-hand side `-x, ++x, !x, ½x`  
Circumfix operators are such as (...) {...} "..." are all built in and not overwritable [[todo]]

General N-ary operators are currently not supported ( e.g. mathematical equals-with-respect-to x == y % z  [[todo]]:
because they can be rewritten x%z==y%z ? )
Special hardwired ternary operators: array#position=value, list[index]=value, data[pattern]=value, condition?then:else
The first cases can be handled via [[reference]]s

UTF symbols and their english aliases are almost completely identical when parsing and evaluating 1 + 2 == 1 plus 2 == 1
add 2

List of operators and their aliases:
```
* and && 
* times *
* div / ÷
* equal equals =
* be :=
* more bigger >
* less smaller <
```
Keywords that resolve to operators depending on context:
```
is in of to from sub super
```

Operators are usually [[pure]] meaning that they are side effects free and do not use global information.

Operators can be modifying, such as `++`, `+=` and `<<` as in

`cout << "Hello" << " " << "world!" << endl;`

## Operator overloading
The behavior of operators can be documented or changed by declaring either the symbol or the name
`to add a tree to an image: paint tree on image`  
`tree + image := paint tree on image`

All Operators automatically receive a self modifying variant `x ⊛= b` is always a shorthand for `x = x ⊛ b` for all custom operator.


Introducing a new operator changes the lexical specification of the language, which changes the lexical analysis. The arity and precedence of the operator is then part of the phrase syntax of the language, which changes the phrase-level analysis. For example, adding an operator @ requires lexing and tokenizing this character, and the phrase structure (syntax tree) depends on the arity and precedence of this operator.