An [ABI](https://en.wikipedia.org/wiki/Application_binary_interface) Application binary interface is the low level convention with which machine code interacts with each other.

Since WASM is pretty primitive and language agnostic, there is a unique opportunity to define a new ABI! One which at least contains a minimal concept of classes.

That is: the data representation of types and the calling convention how these [[types]] are passed.

designing and ABI is no simple feat. if only all the smart hats that design the wonderful swift could get together and create a slightly different new ABI from all the mistakes & things that they've learned:  
https://gankra.github.io/blah/swift-abi/

Thanks to [[multi-value]] being already a defactor standard in [[wasm]], the [[Angle]] ABI fully makes use of it:

All functions are [[polymorphic]] in parameter and return types: 
each value is a pair of TypedValue(int32,int64)
In fact the pair (int32 int64) is always easy to read as in the Angle [[ABI]]
int32 is always the type 
int64 is always the value, now matter what.

Since our ValueType is different from the wasm-internal Valtype (int32 = 0x7f …), we can still use a sprinkle of magic on them and treat them
as [[smart-pointer]]s. Another rationale for using i32 as pointers and i64 as numbers/values is that 99.9% percent of functions handle types other than int32.

The value can still be a pointer (if the type indicates so), but it shouldn't be a 64bit smart-pointer as there is simply no need for them.

Internally, within functions i32 can still be used for counters, loops etc. So the trick would be to use long whenever the keyword int appears in angle
variables, but use int whenever the variables are not exposed. Since users expect int only to represent i32 values, there is no loss in precision if long is
cast to int when calling external imports...

Interesting path: add wasm-unknown-unknown-[[angle]] as target for rust etc

# C interops

⚠️ depending on optimization techniques and so on, there is no generic relyable interface to compiled c functions