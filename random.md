
The opposite of **[[pure]]** [[function]]s are [[input]] [[output]] [[io]] and [[random]] functions.

```
time := now!
time.input? true # reads time from system
time.random? true # time changes and is somewhat random
time.output? false
```

Are not all input functions random? No, in some cases, some stability can be assumed on the input.

Todo: rename/add? [[changing]] functions vs random