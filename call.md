Function calls in Angle are really a matter of pattern matching. [[Bad]] idea? 
Function calls in Angle are [[Julia]] style: they belong to all arguments. => should the 'self'/'this' keyword apply to the first argument?

### Gap Feeding of missing arguments with locals
```
to integrate a function from a to b ...
from = 1
to = 2
integrate sin  # feeds locals as arguments
```
[[Bad]] idea? 
