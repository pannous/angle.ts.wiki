The fundamental data type in Angle is a map.  
Just like how in lisp everything is a list, in angle everything is a map.  
Or internally: a [[node]] with parent, children and values.

`Peter{address="Home 1"}`

is internally represented as

```
Node{
 name="Peter"
 children={
   Node{
     name="address "
     value=Node{
         name="Home 1" 
         type=string
     }  
  }
}
```
null values are omitted 

All functions are automatically broadcasting on lists and [[pair]] values:
```
square number=number*number
square [1 2 3] == [1 4 9]

square [a:1 b:2 c:3] == [a:1 b:4 c:9]

delete file = run `rm $file.name`
delete all files in ls /   # 🧐
```

Even though the map functor is part of angle, in 99% situations it should be superfluous via [[all]]/[[iteration]] as seen above.
