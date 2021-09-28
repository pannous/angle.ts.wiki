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
✖️     |✔️     |✔️         |❌      |✔️     |referenceTypes (externref)
✔️     |✔️     |✔️         |❌      |✔️     |saturatedFloatToInt
✔️     |✔️     |✔️         |✔️         |✔️     |signExtensions
✔️     |❌  |❌      |❌      |✔️     |SIMD
✖️     |✔️     |❌      |❌      |❌  |tailCall
✔️     |✔️     |❌      |❌      |❌  |threads

[wasm-check](https://awesomeopensource.com/project/MaxGraey/wasm-check) code

typeReflection ✖️ funcReferences ✖️

`wat2wasm --enable-all` additionally has these futuristic features:

```
--enable-annotations                     Enable Custom annotation syntax (@js unsigned) not compiled
--enable-gc                              Enable Garbage collection
shared memory:  (memory $mem 1 1 shared)
```

      --enable-simd                            Enable SIMD support
      --enable-threads                         Enable Threading support
      --disable-multi-value                    Disable Multi-value
      --enable-tail-call                       Enable Tail-call support
      --enable-bulk-memory                     Enable Bulk-memory operations
      --enable-reference-types                 Enable Reference types (externref)
      
      --enable-memory64                        Enable 64-bit memory
      --enable-all                             Enable all features