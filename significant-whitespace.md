Angle shamelessly has many situations with significant white-space:
* `2x ≠ [2 x]` implicit multiplication vs lists
* `1 + 1 ≠ 1 +1 == [1 1]` (addition vs sign)
* `a{x} ≠ a {x} == [a x]`  // sure?
* `(a b):c == a b : c ≠ a b:c == a (b:c)`
* `while a < b : c ≠ while a < b:c == while a < (b:c)`
* `a{x} b{x} ≠ a{x}b{x}` (  meta field b belongs to [[property]] a, example: age{value}set{value=it} )
* "abc"#3 = 'c' # yet with whitespace, '#' indicates comments

Done: compiler warning: a {x} => DYM a{x} or a,{x}  
Done: make +1 compiler warning: who writes unnecessary plus signs??
