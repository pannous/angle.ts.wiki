We love the crystal programming language.
It's (only) main shortcomings are:

* missing uniform serialization resulting in
* lack of caching:
* changing a line of code often results in the whole compilation of the project
* this makes compilation often very time consuming aka slow

* missing WASM target
* verbose hash maps {1 => 2, 3 => 4} vs {1:2 3:4}

best features of crystal:
* clear syntax, yet compiled
* if suffix: a = 2 if some_condition
* operator overloading