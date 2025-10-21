# SDK
The complete **Thing Framework**, packaged as a shared `.so` library with license-key access.  
`sdk` exposes the *Thing macros* that interface with the `.so` for compile-time transformation and execution.


*Expanded documentation and detailed usage guides will be added soon.*

## Usage
Store your license key in the `THING_LICENSE` environment variable, then import the SDK:
```nim
import sdk

thing something:
  input a: int
  input b: int
  output string
  return $(a + b)

echo $something(3, 4)

web thing aWebComponent:
  return web:
    box:
      p "Hello world!"

echo $aWebComponent()
```