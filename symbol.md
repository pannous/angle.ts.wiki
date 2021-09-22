# symbols

In wasp, [[data]] and [[code]] have the same [[syntax]].

The main difference is that in data everything is a symbol and nearly nothing is [[evaluated]].

There is an interesting intermediary in un[[charged]] code, where symbols can be [[dangling]]:

All words on the left hand side of [[assignment]]s are treated as [[symbol]]s:
x y z = y*y+u

Here

* y is a bound argument symbol
* z is an unused argument symbol (compiler error or warning)
* u is an external symbol, evaluated immediately on construction, or [[deferred]] in the [[shell]]

x y z := y*y+v

* u is an unbound external symbol, evaluated on calling x(y=1) => error if v is still undefined or `y*y+v!` if v is
  available in the context or as parameter x(y=1,v=2)

What is the point of providing arguments, when unbound external symbols are resolved

```
x y z := y*y+v
x(y=2,v=3) # 7
y=2,v=3;x() # 7
```

arguments are more robust and allow [[pure]] functions. arguments are more more efficient, since unbound external
symbols require function calls to query the current [[context]] on [[evaluation]]