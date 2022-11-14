# goals

## general goal

[[Wasp]] unifies data and code like lisp, adding nested maps (trees) and natural [[syntax]].

[[Angle]] aims towards programming via voice while staying mathematically sound.

### achieved goals

☑ be self-contained and dependency free
☑ compile simple programs to minimal wasm 
☑ produce runtime-free wasm for simple programs
☑ small (<200kb) runtime for complex programs
☑ small (<200kb) wasp compiler running in wasm, dependency free
☑ easy import of other code and modules (builtin wasm linker)  
✔️ batteries included 

### partially achieved
☐ universal [[serialization]]
☐ REPL console (todo: [[serialize]] state between re-compilations)

### open goals
☐ many [[todo]]s
☐ adhere to wasm smart contract standards
☐ many concepts written out here still need implementation
☐ be self-hosted later on (even though the wasp compiler runs in wasm, it's currently written in c(++))
☐ emit [DWARF](https://yurydelendik.github.io/webassembly-dwarf/) sections (or file) for [debugging](https://web.dev/ps-on-the-web/)


### non-goals
𐄂 be a systems language
𐄂 be 100% safe (relying on wasm safety instead of letting developers jump through hoops like [[rust]])
𐄂 produce optimal wasm (while wasp programs are small, they can still be optimized via wasm-opt and wasm-gc!)
𐄂 being self-hosted early on (even though the wasp compiler runs in wasm, it's currently written in c(++))
