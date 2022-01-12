# alias

Aliases are an important mechanism in angle to norm synonyms.

The idea is that developers don't need to memorize specific variants (length, size, count) but are directed to the standard (correct/main) form. The normed synonym is handled at an early system level, similar to how in python the '+' operator resolves to the method 'add' on objects.

# cross resolution
If an object defines any synonym (e.g. one of length, size, count), this property can be accessed via all forms of its aliases. <!-- todo? A compiler warning may be emitted suggesting to use the 'main' form. -->

# ambiguous resolution
If an object defines multiple synonymous properties (e.g. length, size, count) these can still be used individually. A compiler warning may be emitted, warning developers that they are overloading aliases.

# adding aliases
aliases can be added at compile time and runtime via keyword `alias` :
alias length = count


# type aliases
same syntax as other aliases:
```
alias u32=(unsigned int)
alias i32u=u32
```

# aliases.wasp

#operator alias are important for unicode :
The following shall be mapped early to minus early in parsing:
```
0x2010  8208    HYPHEN  ‐
0x2011  8209    NON-BREAKING HYPHEN ‑
0x2012  8210    FIGURE DASH ‒
0x2013  8211    EN DASH –
0x2014  8212    EM DASH —
0x2015  8213    HORIZONTAL BAR  ―
```
etc

range
