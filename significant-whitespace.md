Angle shamelessly has many situations with significant white-space:
* `2x ≠ [2 x]` implicit multiplication vs lists
* `1 + 1 ≠ 1 +1 == [1,1]` (addition vs signed number in list)
* `1 - 1 ≠ 1 -1 == (1, -1)` (subtraction vs signed number in list)
* a{x} ≠ a {x} == [a x] (compile time ambiguity, because the second reading is rarely intended?)
* a{x} b{x} ≠ a{x}b{x} (  meta field b belongs to [[property]] a, example: age{value}set{value=it} )  

todo: what did I mean in the last example?

Since these are border cases there are compile directives/flags to switch to desired behavior on demand  
(e.g. when parsing lisp, sexp, mark or kdl [[data]])

Done: compiler warning: a {x} => DYM a{x} or a,{x}  
Done: make +1 compiler warning: who writes unnecessary plus signs?  
Todo: general warning or error as in swift "inconsistent white space on both sides of operator"
