# D2 WASM Build Setup Analysis

## Overview
D2 has a production-ready WASM build that powers [play.d2lang.com](https://play.d2lang.com). The repository is cloned at `/Users/dirk/Documents/projects/d2-upstream` for reference.

---

## Directory Structure

### Core WASM Implementation
```
d2js/
├── js.go                    # WASM entry point (js && wasm build tag)
├── d2wasm/                  # WASM API implementation
│   ├── api.go              # API registration & wrapper
│   ├── functions.go        # 12 exported WASM functions
│   └── types.go            # Request/Response types
└── js/                     # JavaScript/TypeScript wrapper
    ├── src/
    │   ├── index.js       # Main D2 class entry point
    │   ├── worker.js      # Web worker implementation
    │   ├── platform.js    # Browser/Node detection
    │   └── wasm-loader.*  # Platform-specific WASM loaders
    ├── wasm/
    │   ├── d2.wasm        # Compiled WASM binary
    │   └── wasm_exec.js   # Go WASM runtime shim
    ├── build.js           # Bun build script
    ├── make.sh            # Build automation
    └── package.json       # Published as @terrastruct/d2 npm package
```

---

## Build Tags & Conditional Compilation

### Go Build Tags
Files with `//go:build js && wasm`:
- `d2js/js.go`
- `d2js/d2wasm/api.go`
- `d2js/d2wasm/functions.go`
- `d2js/d2wasm/types.go`

### Runtime Selection Pattern

**WASM Runtime** (`lib/jsrunner/js.go`) - Build tag: `//go:build js && wasm`
```go
type jsRunner struct {
    global js.Value  // syscall/js
}

func (j *jsRunner) Engine() Engine {
    return Native  // syscall/js is "Native" in WASM context
}
```

**Server Runtime** (`lib/jsrunner/goja.go`) - Build tag: `//go:build !js && !wasm`
```go
type gojaRunner struct {
    vm *goja.Runtime  // Goja (pure Go JS engine)
}

func (g *gojaRunner) Engine() Engine {
    return Goja
}
```

**Switching Mechanism** (`lib/jsrunner/jsrunner.go`):
```go
type Engine int

const (
    Goja   Engine = iota
    Native              // syscall/js (used in WASM)
)

type JSRunner interface {
    RunString(code string) (JSValue, error)
    Engine() Engine
}
```

---

## Exported WASM Functions (12 Total)

All registered in `d2js/js.go` via `api.Register()`:

### LSP/IDE Functions
1. **`GetCompletions`** - LSP code completion
2. **`GetParentID`** - Get parent object identifier
3. **`GetObjOrder`** - Get object ordering in diagram
4. **`GetRefRanges`** - Get reference ranges for imports

### Layout Functions
5. **`GetELKGraph`** - Get ELK layout graph (alternative layout engine)

### Core Compilation
6. **`Compile`** - Parse D2 and compile to diagram
7. **`Render`** - Render diagram to SVG (or ASCII)

### Navigation
8. **`GetBoardAtPosition`** - Navigate board hierarchy at cursor position

### Encoding/Decoding
9. **`Encode`** - Encode diagram to string
10. **`Decode`** - Decode string to diagram

### Versioning
11. **`GetVersion`** - D2 version
12. **`GetJSVersion`** - JavaScript wrapper version

---

## API Layer (d2wasm/api.go)

### Request/Response Pattern
```go
type WASMResponse struct {
    Data  interface{} `json:"data,omitempty"`
    Error *WASMError  `json:"error,omitempty"`
}

type WASMError struct {
    Message string `json:"message"`
    Code    int    `json:"code"`
}
```

### Function Signature
All exported WASM functions follow:
```go
func FunctionName(args []js.Value) (interface{}, error) {
    // Parse JSON arguments
    // Execute logic
    // Return data or WASMError
}
```

### Wrapper
```go
func wrapWASMCall(fn func(args []js.Value) (interface{}, error)) js.Func {
    // Handles panic recovery
    // Wraps response in WASMResponse JSON
    // Returns JSON string to JavaScript
}
```

---

## JavaScript/TypeScript Layer (d2js/js/)

### Entry Point
**`src/index.js`** - Main `D2` class exported to npm

### Worker Architecture
- **`src/worker.js`** - WASM worker (executes WASM calls)
- **`src/worker.browser.js`** - Browser-specific Web Worker
- **`src/worker.node.js`** - Node.js Worker Thread

### Platform Detection
- **`src/platform.js`** - Detects browser vs Node
- **`src/platform.browser.js`** - Browser implementation
- **`src/platform.node.js`** - Node.js implementation

### WASM Loading
- **`src/wasm-loader.node.js`** - Node.js file loading
- **`src/elk-loader.browser.js`** - ELK layout engine loader

### Build System
- **`build.js`** - Bun build script (generates dist/)
- **`make.sh`** - Build orchestration (full workflow)

---

## Build Process

### WASM Compilation Command
```bash
GOOS=js GOARCH=wasm go build \
  -ldflags='-s -w -X oss.terrastruct.com/d2/d2js/d2wasm.jsVersion=${JS_VERSION}' \
  -trimpath \
  -o main.wasm ./d2js
```

Key flags:
- `-ldflags -s -w` - Strip debugging (size optimization)
- `-X` - Embed JS version into Go binary
- `-trimpath` - Remove build path from binary (reproducible builds)

### Optimization
Optional post-processing with `wasm-opt` (binaryen):
```bash
wasm-opt -Oz --enable-bulk-memory-opt main.wasm -o main.wasm
```

### Output
Generated to: `d2js/js/wasm/d2.wasm`

---

## Dependencies (go.mod Excerpt)

**Critical for D2 functionality:**
- `github.com/dop251/goja` - Server-side JS runtime (not used in WASM)
- `golang.org/x/image` - Image processing
- `golang.org/x/text` - Text rendering
- Layout engines:
  - `d2js/d2layouts/d2dagrelayout` - Bundled DAG layout (default)
  - `d2js/d2layouts/d2elklayout` - Bundled ELK layout

**No external WASM-specific dependencies** - Uses only stdlib `syscall/js`.

---

## Entry Point Details (d2js/js.go)

```go
//go:build js && wasm

package main

import (
    "syscall/js"
    "oss.terrastruct.com/d2/d2js/d2wasm"
)

func main() {
    api := d2wasm.NewD2API()
    
    // Register all 12 functions
    api.Register("getCompletions", d2wasm.GetCompletions)
    api.Register("getParentID", d2wasm.GetParentID)
    // ... (10 more functions)
    
    // Export to global scope as `window.d2` or `globalThis.d2`
    api.ExportTo(js.Global())
    
    // Fire initialization callback if provided
    if cb := js.Global().Get("onWasmInitialized"); !cb.IsUndefined() {
        cb.Invoke()
    }
    
    select {}  // Block forever (WASM runs event loop)
}
```

### Initialization Pattern
JavaScript code can define `onWasmInitialized` callback to detect WASM module ready state.

---

## Type Definitions (types.go)

### Compile Request
```go
type CompileRequest struct {
    FS        map[string]string  // Virtual filesystem
    InputPath *string            // Entry D2 file
    Opts      *CompileOptions    // Render options
}
```

### Compile Response
```go
type CompileResponse struct {
    FS            map[string]string    // Virtual fs
    InputPath     string               // Entry path
    Diagram       d2target.Diagram     // Compiled diagram
    Graph         d2graph.Graph        // AST graph
    RenderOptions RenderOptions        // Merged options
}
```

### Render Options
- Layout engines: `dagre` (default), `elk`
- Themes: `themeID`, `darkThemeID`
- Styles: `sketch`, `center`, `pad`, `scale`
- Rendering: `ASCII`, `noXMLTag`, `salt`
- Custom fonts: `fontRegular`, `fontItalic`, `fontBold`, `fontSemibold`
- Animation: `animateInterval`, `animateTarget`

---

## npm Package Structure

**Published as:** `@terrastruct/d2@0.1.33`

### Exports
```json
{
  "exports": {
    ".": {
      "browser": "./dist/browser/index.js",
      "import": "./dist/node-esm/index.js",
      "require": "./dist/node-cjs/index.js"
    }
  }
}
```

### Usage Example
```javascript
import { D2 } from '@terrastruct/d2';

const d2 = new D2();
const result = await d2.compile('x -> y');
const svg = await d2.render(result.diagram);
```

---

## Key Integration Points for Typst Plugin

1. **WASM Binary Location**: `d2js/js/wasm/d2.wasm`
2. **Exported Functions**: 12 functions via `globalThis.d2.*`
3. **Request Format**: JSON strings via `args: []js.Value`
4. **Response Format**: JSON string with `{data, error}` structure
5. **Platform Support**: Browser & Node.js via worker architecture
6. **Version Embedding**: `d2wasm.jsVersion` build-time variable

---

## Build Command Summary

### Full Build (from d2js/js/)
```bash
./make.sh all
```

### WASM Rebuild Only
```bash
./make.sh build
```

### Watch Mode
```bash
./make.sh dev
```

### Tests
```bash
./make.sh test
```

---

## Notes for Typst Integration

- **No Goja dependency in WASM** - Pure syscall/js (lightweight)
- **12 focused functions** - Covers compilation, rendering, LSP
- **Virtual filesystem** - Supports imports via `FS` map
- **Multiple layout engines** - Dagre (default), ELK (optional)
- **Custom fonts** - Can inject TTF fonts as byte arrays
- **Theme support** - Built-in themes + custom overrides
- **Worker pattern** - Can run in dedicated thread (avoid blocking)

The WASM build is production-ready and used by millions of D2 diagram renders daily on play.d2lang.com.
