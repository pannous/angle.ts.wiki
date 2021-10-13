`(1 2 3) {1 2 3} [1 2 3]` all denote a list with 3 elements.
`{a:1 b:2 c:3} [a:1 b:2 c:3] (a:1 b:2 c:3)` all denote a [[map]] with 3 elements.

The fundamental data type of lisp is a list,   
The fundamental data type of wasp is a [[node]]:

A node can express different forms of [[data]], it contains a list of other nodes, which might be [[key]]-[[value]]-[[pair]]s, naturally forming [[map]]s which can be evaluated as [[block]]s.

lists can have different grouping symbols:  
separators ',' ';' '\n' '\t' ' ' '|' and  
enclosures '()' '[]' '{}'.

These different enclosures have slightly different semantics:  
* () [[group]]s are used for [[tuples]]
* {} [[object]]s are used for [[blocks]]
* [] [[pattern]]s are used for [[matching]] and [[indexing]]

However, Without special context, all combinations of enclosures and groupings are identical denotations for lists:
```
a={1 2 3}
b=[x,y,z]
c=("u";"v";"w")
d=1,2,3
e=1;2;3
f={
 x=1
 y=2
 z=3
}// functions as lists of statements/expression separated by '\n' are still a kind of list
```

* square braces can have special semantics as [[pattern]]s 
* curly braces can have special semantics as [[closure]]s / [[code]]

As such, cvs and tsv files are valid [[data]] in [[wasp]].
Lists with different enclosures and groupings can be nested to form 
higher order [[array]]s, [[map]]s, [matrices](matrix), [[tensor]]s etc:
`m=(1 2; 3 4)`

# custom enclosures
Utf has a variety of enclosures, angle supports them out of the box. 
```
() ﴾ ﴿ ﹙﹚（ ） ⁽ ⁾  ⸨ ⸩
{} ﹛﹜｛｝    ﹝﹞〔〕〘〙  
[] 〚〛〖〗【】『』「」｢｣ ⁅⁆
«» 《》〈〉〈〉
︷ ︵ ﹁ ﹃ ︹ ︻ ︽
︸ ︶ ﹂ ﹄ ︺ ︼ ︾
```
By default these act just like common [[group]]s however custom circumflex operator overloading is planned.

also: ‖…‖ norm, floor and ceiling operators 

# mathematical vectors

within curly braces `{}` all groupings act as column forming!
otherwise ' ' and ',' act as row forming, whilst ';' and '\n' act as column forming!

```
x=(1 2) y={3 4} 
x*y = 11 // 1*3+2*4
```

All functions automatically consume lists via auto [[broadcasting]]:
```
square:=it*it
square 1 2 3 == 1 4 9
```

lists have outer operators, inner operators and element wise operators:
```
x={1 2}
x x = (1 2; 1 2) // outer concatenation
x + x = (1 2 1 2)  // list concatenation
x .+ x = (2 4)  // element wise addition
x \+ x = (2 4)  // inner addition
x /+ x = (2 3; 3 4) // outer addition
```



The following is typical data with implicit lists in [[wasp]]:
```
v=1,2,3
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

Todo: maybe add compiler warning for [] lists:  
"patterns [] have special semantics in wasp and should be avoided as lists. Use () for lists instead"

# Tuples 
A tuple is a [[list]] with fixed length and fixed size.
A named tuple is a map with fixed keys, length and size.

Because of these properties addition of tuples is element wise:
( 1 2 3 ) + ( 4 5 6 ) == (5 7 9)

This is an important distinction to object lists where 
{1 2 3 } + { 4 5 6 } == {1 2 3 4 5 6 } 

Unlike in some other languages, tuples in angle can be both mutable and immutable (constant final).

To be safe angle has explicit element wise operations .+ etc

Todo: can the ++ operator be overloaded for tuple concatenation ? Conflicts with element wise increase

