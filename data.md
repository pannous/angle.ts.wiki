Angle usually uses the [wasp](https://github.com/pannous/) data format:

```
person{name="Joe"}
person{name:"Joe" number:12345 address:{street=…}}
```


[[block]], [[code]] and [[closure]] are very similar concepts:  
* every [[data]] with the intention of being [evaluated](evaluation) is a [[block]]
* every [[block]] with concrete binding is [[code]]
* every [[code]] with a local-only binding is a [[closure]]

Apart from the above canonical format, Angle can also consume [[lisp]]/[mark](https://github.com/pannous/mark)/polish-notation style data:  
```(person (name Joe))```

Since these formats have different semantics, the lisp style needs a special keyword to activate the slightly modified parser.
