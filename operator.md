Functions expect their arguments on the right hand side
Suffix operators expect their arguments on the left-hand side e.g. ²=square `x²`
Infix operators expect their arguments on both side: `x+y` `x*y` ...
Prefix operators expect their arguments on the right-hand side `-x, ++x, !x, ½x`
Circumfix operators are such as (...) {...} "..." are all built in and not overwritable [[todo]]
N-ary operators are currently not supported ( x = 5 % 7  [[todo]]: because they can be rewritten x%7==5 ? )

Operators are usually [[pure]] meaning that they are side effects free and do not use global information

Operators can be modifying, such as `++`, `+=` and `<<` as in

`cout << "Hello" << " " << "world!" << endl;`


Introducing a new operator changes the lexical specification of the language, which changes the lexical analysis. The arity and precedence of the operator is then part of the phrase syntax of the language, which changes the phrase-level analysis. For example, adding an operator @ requires lexing and tokenizing this character, and the phrase structure (syntax tree) depends on the arity and precedence of this operator.