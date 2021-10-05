Functions group externally square 1 + 2 == square(1 + 2) VS √4+5=√(4)+5 Operators group tighter than functions

Functions expect their arguments on the right hand side  
Suffix operators expect their arguments on the left-hand side e.g. ²=square `x²`  
Infix operators expect their arguments on both side: `x+y` `x*y` ...  
Prefix operators expect their arguments on the right-hand side `-x, ++x, !x, ½x`  
Circumfix operators are such as (...) {...} "..." are all built in and not overwritable [[todo]]  
N-ary operators are currently not supported ( x = 5 % 7  [[todo]]: because they can be rewritten x%7==5 ? )

General N-ary operators are currently not supported ( e.g. mathematical equals-with-respect-to x == y % z  [[todo]]:
because they can be rewritten x%z==y%z ? )
Special hardwired ternary operators: array#position=value, list[index]=value, data[pattern]=value, condition?then:else
The first cases can be handled via [[reference]]s

UTF symbols and their english aliases are almost completely identical when parsing and evaluating 1 + 2 == 1 plus 2 == 1
add 2

List of operators and their aliases:
```
* and && 
* or ||
* not !
* times mul *
* div / ÷
* mod modulo %
* equal equals ==
* more / bigger >
* less / smaller <
* exp / to the ^
* increase ++ 
* increase … by  +=
* reduce --
* reduce … by  -=
* divide … by  /=
* to … / … be :=  
* be :=
* is := or == or instance
* then / pipe |
* of in @
* 's with .
* that / with / filter []
* index nr 1st 2nd 3rd 4th nth _th #
* xor nand (NO symbol!) 

```

Keywords that resolve to operators depending on context:
```
is in of to from sub super
```

The '=' operator is context sensitive: usually it acts as assignment like :=, in conditions it acts as comparison like ==

Operators are usually [[pure]] meaning that they are side effects free and do not use global information.

Operators can be self modifying, such as `++`, `+=` and `<<` as in

`cout << "Hello" << " " << "world!" << endl;`

## control flow keywords
if then else otherwise
once when times
try catch except
while until unless
 
## Infix operators
Infix operators in Angle (as in Julia) are simply functions that can be used with an alternative syntax.

## Operator overloading

The behavior of operators can be documented or changed by declaring either the symbol or the name
`to add a tree to an image: paint tree on image`  
`tree + image := paint tree on image`

All Operators automatically receive a self modifying variant:
`x ⊛= b` is always a shorthand for `x = x ⊛ b` for all custom operator.

Introducing a new operator changes the lexical specification of the language, which changes the lexical analysis. The arity and precedence of the operator is then part of the phrase syntax of the language, which changes the phrase-level analysis. For example, adding an operator @ requires lexing and tokenizing this character, and the phrase structure (syntax tree) depends on the arity and precedence of this operator.

Functions group externally: square 1 + 2 == square(1 + 2) VS √4+5=√(4)+5
Operators group tighter than functions 


See k programming language
https://estradajke.github.io/k9-simples/k9/index.html
https://news.ycombinator.com/item?id=28493283
