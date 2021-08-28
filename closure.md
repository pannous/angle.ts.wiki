
[[block]], [[code]] and [[closure]] are very similar concepts:  
* every [[data]] with the intention of being [evaluated](evaluation) is a [[block]]
* every [[block]] with concrete binding is [[code]]
* every [[code]] with a local-only binding is a [[closure]]

closures are anonymous functions and [[function]]s are just names closures.
Todo: is a closure bound to a [[variable]] identical to a function?

The javascript closures notation x => x*x is beautiful but a bit hard to type   
`square = x :: x*x` better alternative?

Are the concepts of map and closure unifyable? If so one might simply write  
`square = x : x*x`

Is it possible to write closure as `x : x*x`? so  
`{x:x*x}(3) == 9` ?   
`map [1 2 3] {x:x*x}  == [1 4 9]` or even  
`map [1 2 3] x:x*x  == [1 4 9]` ?
`map [1 2 3] {it*it}`
`map [1 2 3] square`
[[todo]]

Alternative potential syntax for closures:
```
map [1 2 3] x:x*x
map [1 2 3] x::x*x
map [1 2 3] x=>x*x
map [1 2 3] x->x*x
map [1 2 3] x >> x*x   # c++ are gonna hate this, as are bit shifts
map [1 2 3] x :> x*x   # functor fun ;) 
map [1 2 3] (x){x*x}  
map [1 2 3] «x» x*x
map [1 2 3] {it*it}
map [1 2 3] it*it # no! it could be already evaluated!!
map [1 2 3] {|x| x*x} #meh
map [1 2 3] {x in x*x} 
```
 # [[beauty]]ful [[swift]]

The :: syntax is nice because it matches the 'block' semantic and is easy to type 
Special superfluous symbols 𐬺 𐬻 𐬼 𐬽 𝄈 ⣤⠶⠛⠭⣉⣒

Rust and ruby style:
```
let sum = [1, 4, 2, 3].iter().cloned()
    .filter(|x| x % 2 == 0)
    .fold(0, |sum, i| sum + i);
```
has it's own charm because it is easier to type than => and |x| is reminiscent of (x) as parameter.
