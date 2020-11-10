Functions can be defined in the following natural ways:
```
function square (n: number){ n*n }
to square a number: return it * it
square of a number = it * it
square(number n)=n*n
square(n)=n*n
```

Under the hood all are represented equally: as the [[charged]] [[data]]
```
square = {it*it}
```
Together with an entry in the [[pattern]] dictionary
[:square, number] => &square 
denoting that the symbol 'square' together with the type number should be [[resolve]]d to the function square.

Functions are unary prefix [[operators]], that is in an expression
` a f b c ` they get parsed as ` a (f (b c)) `

Every function generates a suffix operator:
square 2 == 2 squared

[[Todo]] : do they have the same precedence? I.e. does  
`square 1+2 == 1+2 squared`  
`square 1+2 == 1 + (2 squared)` ?