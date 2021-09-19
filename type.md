[[data]] in [[angle]] is a tree of [[node]]s in [[wasp]] syntax

Angle and wasp have internal types which should mostly be isolated from users,  
as well as exposed types which should be

A node has a [[type]], which is itself a node.

A node has these different **internal primitive** types(kinds),  
all aligning to 64 bits in the form of [[smart pointer]]s:

* [[nil]]s : Null types
* [[object]]s : {…} [[block]] [[data]]  with children denoted by {}, closures
* [[group]]s : (…) meta params parameter attributes lists denoted by ()
* [[pattern]]s : […] selectors matches, annotations! [public export extern] function mul(x,y){x*y}
* [[string]]s
* [[long]]s : also for storing ints and bools 
* [[real]]s : for storing floats and doubles
* [[pointer]]s : internal wasm [[pointer]]

[[optional]] and [[required]] type values are encoded with a special bit.

[[NodeTypes.h]] and [[NodeValues.h]]
To avoid name clashing, all type names end with s: