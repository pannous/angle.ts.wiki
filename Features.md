## Adaptions

Adaptions Are Not new [[inventions]], but cherry-picking the most beautiful, powerful and sane [[features]] of other modern programming languages, especially Julia, Swift, Crystal and Kotlin but definitely not Java. Those adoptions include 
### As for typing
```x as number = 9```
```number x = 9```
`x is number 9`
`x is number`
`x is a number`
Because of [[optional typing]] and [[type inference]] this is mostly superfluous, but can speed up compile time and stabilize APIs.
Similar to how the '+' operator is just a synonym for the overloadable _add_ function, if one says `9 as string` it calls a `convert` function if available. In this case `convert number to string: return atoi(number)`

### it keyword in closures
### multiple dispatch
### optional typing
### copy on write 
for large structures ideally "**diff modification**"
This Megabyte object a' is the same as a except for property x which is y instead of z.
Difficult to implement and mention, but could bring performance boost in version 3.0
### self hosting 
(secondary goal to not bias language design)