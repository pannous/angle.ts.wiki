# wasm

Since wasm is [supported](https://caniuse.com/?search=wasm) pretty much universally for some time now we can now ask for
the next steps after the MVP:

https://wasm-feature-detect.surma.technology/

Supported wasm features as of 2021:

Most importantly [[multi-value]] is supported on all platforms

Node16|Chrome|Safari |WebKit|Firefox |Feature
------|------|-------|------|--------|---------
✔️     |✔️     |✔️         |✔️         |✔️     |[multiValue](multi-value)
✔️     |✔️     |✔️         |✔️         |✔️     |bigInt
✔️     |✔️     |✔️         |❌      |✔️     |bulkMemory
❌     |✔️  |❌      |❌      |❌  |exceptions
?     |❌  |❌      |❌      |❌  |memory64
✔️     |✔️     |✔️         |✔️         |✔️     |mutableGlobals
✔️[1]     |✔️     |✔️         |❌      |✔️     |referenceTypes (externref)
✔️     |✔️     |✔️         |❌      |✔️     |saturatedFloatToInt
✔️     |✔️     |✔️         |✔️         |✔️     |signExtensions
✔️     |❌/✔️  |❌      |❌      |✔️     |SIMD
✖️     |✔️/❌     |❌      |❌      |❌  |tailCall
✔️     |✔️/❌     |❌      |❌      |❌  |threads
?     |?       |?      | ?    |  ?   |typeReflection
?     |?       |?      | ?    |  ?   |[funcReferences](https://github.com/WebAssembly/function-references)
?     |?       |?      | ?    |  ?   |interface types!
?     |?       |?      | ?    |  ?   |[type imports](https://github.com/WebAssembly/proposal-type-imports)
?     |?       |?      | ?    |  ?   |[import/script type=module](https://github.com/WebAssembly/esm-integration/tree/main/proposals/esm-integration)

Most importantly [[multi-value]] is supported on all platforms

Apple is intentionally limiting the mobile web to force your hand to create an app.

The [GC proposal](https://github.com/WebAssembly/gc) has types like struct and array, which are a subset of interface
types.

[interface types](https://github.com/WebAssembly/interface-types) are different from
[reference types](https://github.com/WebAssembly/reference-types/blob/master/proposals/reference-types/Overview.md)

# Interface Types

## motivations

With the newly-added externref, WebAssembly can import JavaScript functions that create JavaScript values that can be
passed to the Web IDL functions via the ECMAScript Binding, but the performance of this approach may be even worse than
the JIT-optimized glue code.

```
(type $Coord (record (field "x" s32) (field "y" s32)))
```

```
intertype ::= u8 | s8 | s16 | u16 | s32 | u32 | s64 | u64 | f32 | f64
            | char
            | (list <intertype>)
            | (record (field <name> <id>? <intertype>)*)
            | (variant (case <name> <id>? <intertype>?)*)
```

While core wasm's valtype contains reference values which refer to mutable state, intertype compound values are
transitively immutable.

https://github.com/WebAssembly/interface-types/blob/main/proposals/interface-types/Explainer.md

```
the following abbreviations only exist in the concrete formats:
                                      string ≡ (list char)
                        (tuple <intertype>*) ≡ (record ("𝒊" <intertype>)*) for 𝒊=0,1,...
                             (flags <name>*) ≡ (record (field <name> bool)*)
                                        bool ≡ (variant (case "false") (case "true"))
                              (enum <name>*) ≡ (variant (case <name>)*)
                        (option <intertype>) ≡ (variant (case "none") (case "some" <intertype>))
                        (union <intertype>*) ≡ (variant (case "𝒊" <intertype>)*) for 𝒊=0,1,...
(expected <intertype>? (error <intertype>)?) ≡ (variant (case "ok" <intertype>?) (case "error" <intertype>?))
```


# .wit file format

The intention of the [wit format](https://github.com/bytecodealliance/wit-bindgen/blob/main/WIT.md) is that it maps down to interface types, so the goal of name resolution is to effectively create the type section of a wasm module using interface types. Definitions of named types such as record foo { ... } are intended to map roughly to declarations in the type section of new types.

```
record person {
  name: string,
  age: u32,
}
hello: function(who: person) -> string
```


# interface type adapter module with adapter functions

```
(adapter_module
  (module $CORE
    ;; …
  )
  (instance $core (instantiate $CORE))
  (import "duplicate" (adapter_func $dup (param string) (result string string)))
  (import "print" (adapter_func $print (param string)))
  (adapter_func (export "print_twice") (param string)
    call_adapter $dup
    call_adapter $print
    call_adapter $print
  )
  (adapter_func $return_one_of (param string string i32) (result string)
    i32.eqz
    (if (param string string) (result string)
      (then return)
      (else drop return))
  )
)
```

# adapter instructions

```
rotate $n : [ Tn+1 ... T0 ] -> [ Tn ... T0 Tn+1 ]
call_adapter $f : [ P* ] -> [ R* ]
<it>.lift_<ct> : [ ct ] -> [ it ]
<ct>.lower_<it> : [ it ] -> [ ct ]
char.lift : [ i32 ] -> [ char ]
char.lower : [ char ] -> [ i32 ]
list.lift $List $done $liftElem $destructor? : [ T:<valtype>* ] -> [ $List ]
list.lift_count $List $liftElem $destructor? : [ T*, count:i32 ] -> [ $List ]
list.has_count : [ (list T) ] -> [ (list T), maybe_count:i32, condition:i32 ]
list.is_canon : [ (list E) ] -> [ (list E), maybe_byte_length:i32, condition:i32 ]
list.lift_canon $List <memidx>? $destructor? : [ T*, offset:i32, byte_length:i32 ] -> [ $List ]
list.lower_canon <memidx>? : [ offset:i32, (list E) ] -> []
record.lift $Record $liftFields $destructor? : [ T:<valtype>* ] -> [ $Record ]
record.lower $Record $lowerFields : [ T:<valtype>*, $Record ] -> [ U:<valtype>* ]
variant.lift $Variant $case $liftCase? $destructor? : [ T:<valtype>* ] -> [ $Variant ]
variant.lower $Variant $lowerCase* : [ T:<valtype>*, $Variant ] -> [ U:<valtype>* ]
```

```
(module
  (func $foo (param i32 f32))

  (@interface func $adapter_foo (export "foo") (param s32) (param f32)
    arg.get 0
    s32-to-i32
    arg.get 1
    call-core $foo)
  (@interface func (export "bar") (param s32) (param f32)
    arg.get 0
    arg.get 1
    call-adapter $adapter_foo)
  (type $tf (func (result funcref)))
  (type $tg (func (result (ref $proc))))
    )
```

# Typed Function References

https://github.com/WebAssembly/function-references

Unlike funcref and the existing call_indirect instruction, typed function references need not be stored into a table to
be called (though they can)

## Heap types

part of Typed Function References

https://github.com/WebAssembly/function-references/blob/master/proposals/function-references/Overview.md#types

heaptype ::= <typeidx> | func | extern reftype ::= ref null? <heaptype>

ref.func creates a function reference from a function index call_ref calls a function through a reference func.bind
creates or extends a closure by binding one or several parameters let … locally binds operands to variables

ref.func $f : [] -> [(ref $t)]
0x14 call_ref : [t1* (ref null $t)] -> [t2*]
0x15 return_call_ref : [t1* (ref null $t)] -> [t2*]
0x16 func.bind $t' : [t0* (ref null $t)] -> [(ref $t')]
0x17 let <blocktype> (local t)* instr* end : [t1* t*] -> [t2*]
ref.null ht: [] -> [(ref null ht)]
ref.is_null 0xd3 ref.as_non_null : [(ref null ht)] -> [(ref ht)]
0xd4 br_on_null $l checks for null and branches if present 0xd6 br_on_non_null $l : [t* (ref null ht)] -> [t*]

# Type Imports

https://github.com/WebAssembly/proposal-type-imports/blob/master/proposals/type-imports/Overview.md

```
(import "..." "..." (type $t))
(export "..." (type <heaptype>))
(type $t (private <valtype>*))
```

E.g. a file API might look like

```
(import "file" "File" (type $File any))
(import "file" "open" (func $open (param $name i32) (result (ref $File))))
(import "file" "read_byte" (func $read (param (ref $File)) (result i32)))
```

with private implementation

```
  (type $File (export "File") (private i32))  ;; file handle
```

Instructions type <typetype> is an import description with a type constraint sub <heaptype> describes the type of a type
import, with an upper bound

private <valtype>* is a new form of type definition private.new <typeidx> creates a value of private type
private.get <typeidx> <fieldidx> reads a field from a private value

### wasm binary format

    deftype is a new category of defined types that generalises the contents of the type section
        deftype ::= <functype> | <privatetype>
        module ::= {..., types vec(<deftype>)}

# module-linking

https://github.com/WebAssembly/module-linking/blob/main/design/proposals/module-linking/Explainer.md

# esm-integration

https://github.com/WebAssembly/esm-integration/tree/main/proposals/esm-integration

```
import {foo} from "./myModule.wasm";
<script type=wasm src="myModule.wasm"> 
```

[wasm-check](https://awesomeopensource.com/project/MaxGraey/wasm-check) code

