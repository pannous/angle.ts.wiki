In [lambda](closures) expressions, the `it` keyword refers to the first (implicit) argument, otherwise it refers to [[self]] or the last [[result]], which can be very ambivalent:

```
double:=it*2 # ok, implicit argument for function 'double'
double:it*2 # may evaluate to anything later
double=it*2 # ok, [evaluate](evaluation) immediately?
```
Todo: [[ambiguity]]?