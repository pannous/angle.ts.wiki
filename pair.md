[[key]]-[[value]] pairs are a fundamental building block of the angle language:
`hello:world` is an object with name hello and value world (both unspecified symbols)

builtin [[data]] and [[block]]s are maps of key pairs.

There is a fundamental difference between key-pairs and true pairs = 2-tuples!  
⚠️ `a:b != (a b)`  
In key-pairs the key is always a symbol, in true pairs it can be any object.