The fundamental data type in Angle is a map.
Just like how in lisp everything is a list, in angle everything is a map.
Or internally: a node with parent, children and values.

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

All functions are automatically broadcasting:
```
square number=number*number
square [1 2 3] == [1 4 9]

delete file = run `rm $file.name`
delete all files in ls /   # 🧐
``
