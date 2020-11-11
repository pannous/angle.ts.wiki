Angle shamelessly has many situations with significant white-space:
* `2x ≠ [2 x]` implicit multiplication vs lists
* `1 + 1 ≠ 1 +1 == [1 1]` (addition vs sign)
* a{x} ≠ a {x} == [a x]

Done: compiler warning: a {x} => DYM a{x} or a,{x}  
Done: make +1 compiler warning: who writes unnecessary plus signs??
