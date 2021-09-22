# wasm

Since wasm is [supported](https://caniuse.com/?search=wasm) pretty much universally for some time we can now ask for the next steps after the MVP:

https://wasm-feature-detect.surma.technology/

Supported wasm features as of 2021:

|Chrome|Safari |WebKit|Firefox |Feature
|------|-------|------|-------|-----------
|✔️     |✔️         |✔️         |✔️     |bigInt
|✔️     |✔️         |❌      |✔️     |bulkMemory
|❌  |❌      |❌      |❌  |exceptions
|❌  |❌      |❌      |❌  |memory64
|✔️     |✔️         |✔️         |✔️     |[multiValue](multi-value)
|✔️     |✔️         |✔️         |✔️     |mutableGlobals
|✔️     |✔️         |❌      |✔️     |referenceTypes
|✔️     |✔️         |❌      |✔️     |saturatedFloatToInt
|✔️     |✔️         |✔️         |✔️     |signExtensions
|❌  |❌      |❌      |✔️     |simd
|✔️     |❌      |❌      |❌  |tailCall
|✔️     |❌      |❌      |❌  |threads
