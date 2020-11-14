**Pure** [[functions]] are **side effects free** and **do not use external information**.


Purity can be declared or inferred
```
square x = x*x
square.pure? true

purely square x = x*x  # ok declared purity confirmed inferred purity by compiler
square.pure? true

purely calculate fibonacci number n := fib_cache[n]=fib(n)  # error: function declared as pure uses externals
purely calculate fibonacci number n := return fib_cache[n]  # error: function declared as pure has side effects 
purely calculate fibonacci number n := fibonacci(n-1) + fibonacci(n-2) # ok, declared purity confirmed by compiler

```

[[Operators]] are usually [[pure]]