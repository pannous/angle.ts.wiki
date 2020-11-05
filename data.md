Angle usually uses the [wasp](https://github.com/pannous/) data format:

```
person{name="Joe"}
person{name:"Joe" number:12345 address:{street=…}}
```


[[block]], [[code]] and [[closure]] are very similar concepts:  
* every [[data]] with the intention of being [evaluated](evaluation) is a [[block]]
* every [[block]] with concrete binding is [[code]]
* every [[code]] with a local-only binding is a [[closure]]

## Significant colon
There is a subtle difference between  
`person{name:"Joe" address{street:"no way 123"}}`  
`person:{name="Joe" address:{street="no way 123"}}`  

While both construct an object `person`, the variant with colon constructs pure data while the variant without colon constructs the person **via a [[constructor]]**, if available.

So if previously [[type]] person is defined like
``` a person has a random id ```
then Joe will automatically derive that id if constructed as person{name:"Joe"}.
The pure data built with person:{name="Joe"} only has a [[soft-type]] of person, an elusive unenforced type hint.


Apart from the above canonical format, Angle can also consume [[lisp]]/[mark](https://github.com/pannous/mark)/polish-notation style data:  
```(person (name Joe))```

Since these formats have different semantics, the lisp style needs a special keyword to activate the slightly modified parser.
