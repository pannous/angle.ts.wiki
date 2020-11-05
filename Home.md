Welcome to the angle wiki!

closure does have maps!
`({:a 1 :b 2} :b) => 2`

make optionally as `unknown` default but enable way to specify the requirement of fields:
```
to get movie time of user with name and zip:...
to place order for user with last name and address:...
```
julia style
```
movie-time (user:{name, address: zip} ) = ...
```

Nested optionality thanks to Rick Hickey from closure

These required attributes can also be inferred from the compiler:
```movie-time(user)=print its name + its zip
peter{lastname=fox zip=1234}
movie-time(peter) // compiler warning/error: movie time requires peter to have a name
// extra: did you mean lastname?
```

[[null]] [[optional]] [[typing]]

[[polymorphism]]

[[inventions]]

[[features]]

[[choices]]

[[questions]]