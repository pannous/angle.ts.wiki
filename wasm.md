# wasm

Since wasm is [supported](https://caniuse.com/?search=wasm) pretty much universally for some time now we can now ask for
the next steps after the MVP:

https://wasm-feature-detect.surma.technology/

Supported wasm features as of 2021:

Most importantly [[multi-value]] is supported on all platforms

Node16|Chrome|Safari |WebKit|Firefox |Feature
------|------|-------|------|--------|---------
✔️     |✔️     |✔️         |✔️         |✔️     |bigInt
✔️     |✔️     |✔️         |❌      |✔️     |bulkMemory
✖️     |❌  |❌      |❌      |❌  |exceptions
?     |❌  |❌      |❌      |❌  |memory64
✔️     |✔️     |✔️         |✔️         |✔️     |[multiValue](multi-value)
✔️     |✔️     |✔️         |✔️         |✔️     |mutableGlobals
✔️[1]     |✔️     |✔️         |❌      |✔️     |referenceTypes (externref)
✔️     |✔️     |✔️         |❌      |✔️     |saturatedFloatToInt
✔️     |✔️     |✔️         |✔️         |✔️     |signExtensions
✔️     |❌  |❌      |❌      |✔️     |SIMD
✖️     |✔️     |❌      |❌      |❌  |tailCall
✔️     |✔️     |❌      |❌      |❌  |threads
?     |?       |?      | ?    |  ?   |typeReflection
?     |?       |?      | ?    |  ?   |function references (funcReferences)
?     |?       |?      | ?    |  ?   |interface types

[1] node --experimental-wasm-reftypes
https://github.com/WebAssembly/interface-types/blob/main/proposals/interface-types/Explainer.md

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

[wasm-check](https://awesomeopensource.com/project/MaxGraey/wasm-check) code

typeReflection ✖️ funcReferences ✖️

`wat2wasm --enable-all` additionally has these futuristic features:

```
--enable-annotations                     Enable Custom annotation syntax (@js unsigned) not compiled
--enable-gc                              Enable Garbage collection
shared memory:  (memory $mem 1 1 shared)
```

`

Wasm structure types
`
(type $point (struct (field $x f64) (field $y f64) (field $z f64)))
`