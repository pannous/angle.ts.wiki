# wasm

Since wasm is [supported](https://caniuse.com/?search=wasm) pretty much universally for some time now we can now ask for
the next steps after the MVP:

https://wasm-feature-detect.surma.technology/

Supported wasm features as of 2021:

Node16|Chrome|Safari |WebKit|Firefox |Feature
------|------|-------|------|--------|---------
✔️     |✔️     |✔️         |✔️         |✔️     |bigInt
✔️     |✔️     |✔️         |❌      |✔️     |bulkMemory
✖️     |❌  |❌      |❌      |❌  |exceptions
?     |❌  |❌      |❌      |❌  |memory64
✔️     |✔️     |✔️         |✔️         |✔️     |[multiValue](multi-value)
✔️     |✔️     |✔️         |✔️         |✔️     |mutableGlobals
✖️     |✔️     |✔️         |❌      |✔️     |referenceTypes
✔️     |✔️     |✔️         |❌      |✔️     |saturatedFloatToInt
✔️     |✔️     |✔️         |✔️         |✔️     |signExtensions
✔️     |❌  |❌      |❌      |✔️     |simd
✖️     |✔️     |❌      |❌      |❌  |tailCall
✔️     |✔️     |❌      |❌      |❌  |threads

[wasm-check](https://awesomeopensource.com/project/MaxGraey/wasm-check) code

typeReflection ✖️ funcReferences ✖️

Most importantly [[multi-value]] is supported on all platforms

Apple is intentionally limiting the mobile web to force your hand to create an app.