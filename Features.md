## Adaptions

Adaptions and [[guiding principles]] are not new [[inventions]], but cherry-picking the most beautiful, powerful and sane [[features]] of other modern programming languages, especially Julia, Swift, Crystal and Kotlin but definitely not Java. Those adoptions include 
### As for typing
```x as number = 9```
```number x = 9```
`x is number 9`
`x is number`
`x is a number`
Because of [[optional typing]] and [[type inference]] this is mostly superfluous, but can speed up compile time and stabilize APIs.
Similar to how the '+' operator is just a synonym for the overloadable _add_ function, if one says `9 as string` it calls a `convert` function if available. In this case `convert number to string: return atoi(number)`
### operators
Like in swift and julia, most unicode symbols can be used as operators or functions.
Angle goes one step further and lets you define **prefix**, **infix** and **suffix** operators with precedence on the spot.
Now we can define within the language, without bloating the parts o and compile:
```
prefix operator ++ of a number reference n := increase n by one 
operator ++ has precedence above operator *

```
This is very important and central to the language as making operator precedence a first class citizen makes much of the language seem less ad hoc, but instead like lisp complex syntax arises from very simple _first principles_.

The `operator` keyword takes any symbol and treats it as quoted, similar to the `function` and `import` keyword.
Should we turn this into a general language feature?
`function blah of symbol =... ?`




### it keyword in closures
### multiple dispatch
### optional typing
### copy on write 
for large structures ideally "**diff modification**"
This Megabyte object a' is the same as a except for property x which is y instead of z.
Difficult to implement and mention, but could bring performance boost in version 3.0
### self hosting 
(secondary goal to not bias language design)