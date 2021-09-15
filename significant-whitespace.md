Angle shamelessly has many situations with significant white-space:
* `2x ≠ [2 x]` implicit multiplication vs lists
* `1 + 1 ≠ 1 +1 == [1 1]` (addition vs sign)
* `a{x} ≠ a {x} == [a x]`  // sure?
* `(a b):c == a b : c ≠ a b:c == a (b:c)`
* `while a < b : c ≠ while a < b:c == while a < (b:c)`
* "abc"#3 = 'c' # yet with whitespace, '#' indicates comments
* `a{x} b{x} ≠ a{x}b{x}` (  meta field b belongs to [[property]] a, example: age{value}set{value=it} )

todo: what did I mean in the last example?

Since these are border cases there is a compiler pragma/directive/flag to switch to each desired behavior on demand  
e.g. when parsing lisp, sexp, mark, csv or kdl [[data]], each mode also activated by file extension

These seemingly different [[data]] formats are really structurally quite similar an create minimal bearing on the parser.

Done: compiler warning: a {x} => DYM a{x} or a,{x}  
Done: make +1 compiler warning: who writes unnecessary plus signs?  
Todo: general warning or error as in swift "inconsistent white space on both sides of operator"

