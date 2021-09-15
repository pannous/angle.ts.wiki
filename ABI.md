An [ABI](https://en.wikipedia.org/wiki/Application_binary_interface) Application binary interface is the low level convention with which machine code interacts with each other.

Since WASM is pretty primitive and language agnostic, there is a unique opportunity to define a new ABI! One which at least contains a minimal concept of classes.

That is: the data representation of types and the calling convention how these [[types]] are passed.

designing and ABI is no simple feat. if only all the smart hats that design the wonderful swift could get together and create a slightly different new ABI from all the mistakes & things that they've learned:  
https://gankra.github.io/blah/swift-abi/

An alternative to [[smart pointers]] would be: all i32 are pointers to linear memory, look there to see the type (use i64 for long/int). Whenever interacting with other (c-compiled) code, any ABI has unknown type semantics anyways. It's per se impossible to know if the other end treats i64 as long or pointer. The rationale for using i32 as pointers and i64 as numbers is that 99.9% percent of functions handle types other than int32.

Internally, within functions i32 can still be used for counters, loops etc.
So the trick would be to use long whenever the keyword int appears in angle variables, but use int whenever the variables are not exposed.
Since users expect int only to represent i32 values, there is no loss in precision if long is cast to int when calling external imports...

Interesting path: add wasm-unknown-unknown-[[angle]] as target for rust etc
