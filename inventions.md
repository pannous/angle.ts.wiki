### Adoptions 
Not new inventions, but cherry-picking the most beautiful, powerful and sane features of other modern programming languages, especially Julia, Swift, Crystal and Kotlin but definitely not Java.
Those [[adoptions]] include **it** keyword in closures, multiple dispatch, optional typing, self hosting (secondary goal to not bias language design)

### To keyword
'**to**' keyword to define verb functions
```angle
To square a number: return it times it
```

### Code completion on dispatch methods
```angle
To square a number: return it times it

3.squ<tab>
3.square is 9
```

### Code completion on dispatch arguments
```angle
To square a number: return it times it

x is number 3
square of <tab>
square of x is 9
```

### Match by type name:
Merge the concept of type and variable (name) in simple functions:

```angle
To assign a photo to a contact:
contact.image = photo
```

### keywords
Reserve all pronouns propositions and particles as [Keywords](https://github.com/pannous/angle/blob/master/angle/english_tokens.py)

### Indexing with '#'
Colors = red, green, blue  
Color#1 is red
