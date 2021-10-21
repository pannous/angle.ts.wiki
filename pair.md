[[key]]-[[value]] pairs are a fundamental building block of the angle language:  
`hello:world` is an [[object]] with name hello and value world (both unspecified symbols)

builtin [[data]] and [[block]]s are [[map]]s of key pairs.

In fact any map is just a [[list]] of pairs and
any list of pairs is a [[map]].

Since it is the fundamental building block of wasp there is no special node [[type]] 'map'

[[group]]s of pairs are named [[tuple]]s :
`(a:1 b:2 c:3)`

⚠️ `a:b != (a b)`  
There is a fundamental difference between key-pairs and true pairs = 2-[[tuple]]s!  
In key-pairs the key is always a symbol, in true pairs it can be any object.

In the [[node]] representation, the key is just the name string of the keyNode.


[[❓]]⚠️ arbitrary keys ARE possible in builtin [[data]] by using the next/children field of nodes/