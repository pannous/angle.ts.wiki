[[open questions]]

Iteration is often implicit since all functions are automatically broadcasting on lists and pair values:
```
square number=number*number
square [1 2 3] == [1 4 9]

square [a:1 b:2 c:3] == [a:1 b:4 c:9]

delete file = run `rm $file.name`
delete files in ls /   # 🧐
```

The [[all]] keyword takes a [[block]] making it a [[functor]] similar to [[map]]:
`all files{delete it}`