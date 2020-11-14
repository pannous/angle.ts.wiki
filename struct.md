### [[struct]]s and named tuples
structs are instances of classes without the [[header]] in memory.
Or put the other way round: classes are thin meta wrappers around structs.
While the type information for struct instances is only available at compile time, the [[header]] of [[class]] [[instances]] is part of the data in memory.

The `struct` keyword in Angle is very similar to c and swift.
The main differences are: Meta information about all structs is stored in the type table.
structs can be part of function dispatch, the only limitation being that they need to be determined at compile time, because unlike class instances, structs do not not know their own type.

Each class has one corresponding `raw type` corresponding to the struct definition of its fields.
[[?]] structs can contain non primitive values while classes can only contain reference types.
That is, in classes int is really resolved as type Integer (or [[int60]][[?]]),
```
class example{
  level:int 
}
```
whereas in structs, int is really resolved as type int32 
```
struct example{
  level:int #int32
}
```
This internal distinction however is almost completely invisible to the developer.

Compare with NamedTuple(x: Int32, y: String) in ruby and record in C#