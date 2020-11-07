Because web assembly is only a 32 bit machine right now but offers 64 bit long pointers we can use those extra bits to store type information.

These rich pointers / valued pointers / [tagged pointers](https://en.wikipedia.org/wiki/Tagged_pointer) would allow distinctions between different typed nulls, and different [[missing]] / [[unknown]] / [[undefined]] [[null]] [[values]], all with the same return type.
```
[0, 1].find(el => el == 0) == 0
[0, 1].find(el => el == 2) == undefined
```
To achieve this, on can split 64 bit pointers into two parts: A type part and a value part.
The first 32 bits could be used for types, the second 32 bits for values.
so 'find' would return (for example) :

```
0x00000000.00000000 == (int,0,[[null]]) 
0x00000000.10000000 == (int,2^28) 
0xC0000000.00000048 == (char,'A') for primitives
0xC8000000.00001D4x == (unicode charpoint 0x1D4x ,'ᵀ') for primitives
0xB7010203.04050607 == (seven bytes: DOS file names ;)
0xC000A000.DEADBEEF = pointer to char array (with or without length bytes)
0x10000000.DEADBEEF = pointer to string
0xA0000000.DEADBEEF = pointer to arguments map {order:'irrelevant',year:2018}
0xFA000000.00000000 == (missing,x) 
0xFE000000.00000000 == (error,x) 
0xFF000000.00000000 == (undefined,x) 
etc
```

Since very big numbers are rarely used, and the transition to [[numbers]] with arbitrary precision should be completely seemingless and hidden from the user, one could also encode i30 and i60 within i32 and i64 to store some extra information and be compatible with above scheme.
```
0xB0123456.789ABCDE = i60 number : i64 minus 4 bit 0xB header for BigNum ;)
0xD0000000.DEADBEEF = 32 bit pointer to i64 value in linear memory 
0xE0000012.DEADBEEF = pointer to object of type 12 ([[Node]] of [[real]]s or custom ⁽ᵘˢᵉʳ⁾ class)
```

0x00000000 = 31 bit numbers  - 0xEFFF.FFFF (2 billion)
0xF0000000 = 31 bit pointer to Node in linear memory, representing _anything_. 

Because usually programs have <2^24 ≈ 16 million pointers, the marker 0xF0 would be distinguishable (for debugging).
This ABI convention would also allow straight-forward passing of value pointers to and fro JS, which only supports i32 args and returns from wasm imports+exports.

OR

leading bits: 00=unsigned i30
leading bits: 01=signed i30
leading bits: 10=null of some kind
leading bits: 11=pointer i30

A similar scheme is already part of wasm specification:
https://en.wikipedia.org/wiki/LEB128  // little endian 257 = 0x81 (001) + 0x02 (256)
