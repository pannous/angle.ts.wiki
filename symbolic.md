All words on the left hand side of [[assignment]]s are treated as symbols:
x y z = y*y+u

Here 
* y is a bound argument symbol
* z is an unused argument symbol (compiler error or warning)
* u is an external symbol, evaluated immediately on construction, or [[deferred]] in the [[shell]]

x y z := y*y+v
* u is an unbound external symbol, evaluated on calling x(y=1) => error if v is still undefined or `y*y+v!` if v is available in the context or as parameter x(y=1,v=2)

What is the point of providing arguments, when unbound external symbols are resolved
```
x y z := y*y+v
x(y=2,v=3) # 7
y=2,v=3;x() # 7
```
