Angle shamelessly has many situations with significant white-space:

* `2x ≠ [2 x]` implicit multiplication vs [[list]]s
* `1 + 1 ≠ 1 +1 == [1 1]` (addition vs sign)
* `1 - 1 ≠ 1 -1 == [1 -1]` (addition vs sign)
* `a{x} ≠ a {x} == [a x]`  // sure?
* `f() ≠ f () == [f ø]`  // function invocation f() vs empty list () // sure?
* friends=[bob tom]; 1.friend is bob // dot followed by symbol is index, otherwise number+dot is number 1.0 !
* # indicates comments IFF '#' is followed by space:
* # items = items.count
* "abc"#3 = 'c'
* `a.b ≠ a. b` property versus fullstop statement separator
* `a: b c == a:(b c)`
* `a:b c == (a:b),c`

Many [[border-case]]s might be ill defined:
* `(a b):c == a b : c ≠ a b:c == a (b:c)`
* `while a < b : c ≠ while a < b:c == while a < (b:c)`
* `a{x} b{x} ≠ a{x}b{x}` (  meta field b belongs to [[property]] a, example: age{value}set{value=it} )
  todo: what did I mean in the last example? getters and setters? age{get{} set{}}??

Since these are border cases there is a compiler pragma/directive/flag to switch to each desired behavior on demand  
e.g. when parsing lisp, sexp, mark, csv or kdl [[data]]; each such mode is also activated by file extension.

Done: compiler warning: a {x} => DYM a{x} or a,{x}  
Done: make +1 compiler warning: who writes unnecessary plus signs?  
Todo: general warning or error as in swift "inconsistent white space on both sides of operator"

