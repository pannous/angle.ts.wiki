
The following is typical data with implicit lists in [[wasp]]:
```
a=1,2,3
m=(1 2 3, 4 5 6)
t=(1 2, 3 4; 5 6, 7 8)
```
Because space, comma, semicolon and Newline have decreasing [[binding]], they can be used to form arrays, matrices, tensors of three, four or higher dimension.

The fundamental data type of lisp is a list,  
The fundamental data type of wasp is a [[node]]  
which contains a list of other nodes, a [[value]] and or a 'next' node which might form  [[key]]-[[value]]-[[pair]]s, naturally forming [[map]]s which can be evaluated as [[block]]s:
```{a b:c d{e f g}}```

When space, comma, semicolon or newline are used purely unmixed, their usage is equivalent, all forming the same list:`1 2 3 == 1,2,3 == 1;2;3`
In context however their semantics vary (as seen above in case of the tensor, or ubiquitously in programming code blocks). Comma and space bind more closely than assignment so that a=1,2,3 can be written without braces.

All functions can be fed with lists because of auto broadcasting: If a method does not have a signature which takes explicit lists, each parameter will get applied individually:
square(1,2,3)==1 4 9