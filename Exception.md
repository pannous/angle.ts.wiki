Exceptions can be represented and handled in the [[ABI]] via [[smart pointer]]s.
We do not need extensions to the WASM MVP in order for this to work:

Every function call in the ABI can be made to be followed by a check whether the return value contains an Exception(pointer). If so, pass it on to the caller by returning immediately, unless the function contains a catch block. This is possible because all functions adhere to our universal [[smart pointer]] scheme.