# Truthiness in angle
Angle stays close to python truthiness: 
nil==false
()==false
Pretty much everything else is truthy

This allows general natural usage of logic for ternary conditional operators:
`a and b or c` is absolutely identical to
`if a then b else c`

