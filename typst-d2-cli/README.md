# Typst D2 Plugin - CLI Preprocessor

Render D2 diagrams in Typst documents **without any filesystem clutter** or intermediate files.

## How It Works

1. Write D2 diagrams inline in your `.typ` files
2. Run `typst-d2 compile` instead of `typst compile`
3. D2 code is extracted, rendered via `d2 - -` (stdin→stdout), and embedded as base64 SVG
4. **Zero temporary files** - entire pipeline is in-memory

## Features

- ✅ **Zero filesystem clutter** - No intermediate `.svg` files created
- ✅ **Full D2 feature support** - All layouts (ELK, TALA, dagre), themes, sketch mode
- ✅ **Inline syntax** - D2 code embedded directly in `.typ` files
- ✅ **Simple workflow** - One command replaces `typst compile`

## Requirements

- **Python 3** (for preprocessor script)
- **D2 CLI** installed and in PATH: https://d2lang.com/tour/install
- **Typst** installed: https://github.com/typst/typst
- **Typst `based` package**: Automatically imported (no manual setup needed)

## Installation

```bash
# 1. Download the preprocessor
curl -O https://raw.githubusercontent.com/.../typst-d2
chmod +x typst-d2

# 2. Move to PATH (optional)
mv typst-d2 /usr/local/bin/

# 3. Verify D2 is installed
d2 --version
```

## Usage

### Write Your Document

```typst
= My Architecture Diagram

#d2[
  client -> server -> database
]

#d2(layout: "elk", theme: "200", sketch: "true")[
  direction: right
  
  user: User {
    shape: person
  }
  
  app: Application {
    ui: Web Interface
    api: REST API
    db: Database {
      shape: cylinder
    }
  }
  
  user -> app.ui: Browse
  app.ui -> app.api: Request
  app.api -> app.db: Query
]
```

### Compile

```bash
# Instead of: typst compile document.typ
# Run this:
typst-d2 compile document.typ

# Output: document.pdf (with embedded SVG diagrams)
```

### Options

```bash
# Specify output file
typst-d2 compile input.typ output.pdf

# Watch mode (TODO: not yet implemented)
typst-d2 watch input.typ
```

## Syntax Reference

### Basic Diagram

```typst
#d2[
  x -> y -> z
]
```

### With Options

```typst
#d2(layout: "elk", theme: "200")[
  # Your D2 code here
]
```

### Available Options

| Option | Values | Default | Description |
|--------|--------|---------|-------------|
| `layout` | `"elk"`, `"tala"`, `"dagre"` | `"elk"` | Layout engine |
| `theme` | `"0"`-`"200"` | default | Theme ID |
| `sketch` | `"true"`, `"false"` | `"false"` | Hand-drawn style |
| `center` | `"true"`, `"false"` | `"false"` | Center in viewbox |
| `scale` | number or `"auto"` | `"auto"` | Scale factor |
| `pad` | Typst length (e.g., `"10pt"`) | `none` | Padding around diagram |

## How It Actually Works

### Step-by-Step Process

1. **Parse** - Scans your `.typ` file for `#d2[...]` blocks
2. **Extract** - Pulls out D2 code and options from each block
3. **Render** - For each diagram:
   ```bash
   echo "x -> y" | d2 --layout=elk --theme=200 - -
   ```
4. **Encode** - Converts SVG to base64
5. **Import** - Adds `#import "@preview/based:0.2.0": decode64` at the top
6. **Replace** - Substitutes `#d2[...]` with `image(decode64("..."), format: "svg")`
7. **Compile** - Runs `typst compile` on the processed document
8. **Cleanup** - Deletes temporary `.typ` file, keeps only your original + PDF

**Result:** Your PDF contains embedded SVGs, no leftover files, clean filesystem.

### Base64 Encoding with `based` Package

Original Typst:
```typst
#d2[x -> y]
```

After preprocessing:
```typst
#import "@preview/based:0.2.0": decode64

image(decode64("PD94bWwgdmVyc2lvbj0iMS4wIj8+PHN2ZyB4bWxucz0i..."), format: "svg")
```

The preprocessor uses the [`based`](https://typst.app/universe/package/based) package to decode base64-encoded SVG data. This approach:
- ✅ Avoids escaping issues with raw SVG strings
- ✅ Works reliably with all SVG content
- ✅ Uses an official Typst package (no custom code)
- ✅ Handles binary data correctly

## Comparison

| Aspect | typst-d2 (this tool) | Manual D2 + Typst | WASM Plugin (impossible) |
|--------|---------------------|-------------------|-------------------------|
| **Setup** | Install script + D2 | Install D2 | N/A (blocked by runtime) |
| **Syntax** | `#d2[code]` | `#image("out.svg")` | `#d2[code]` |
| **Filesystem** | ✅ Clean (no files) | ❌ SVG files everywhere | ✅ Clean |
| **D2 Features** | ✅ 100% (uses real D2) | ✅ 100% | ❌ Impossible to build |
| **Build Command** | `typst-d2 compile` | `d2 ... && typst compile` | `typst compile` |
| **Watch Mode** | Planned | Manual | N/A |

## Examples

See `example.typ` for a complete demo with multiple diagrams.

## Troubleshooting

### "d2 command not found"

Install D2: https://d2lang.com/tour/install

```bash
curl -fsSL https://d2lang.com/install.sh | sh -s --
```

### "No D2 diagrams found"

Make sure you're using the `#d2[...]` syntax, not `#import "lib.typ"` (that's removed during preprocessing).

### Python version issues

Requires Python 3.6+. Check with:
```bash
python3 --version
```

## Limitations

- **No watch mode yet** - Currently only supports single compilation
- **No incremental builds** - Every compile re-renders all diagrams
- **Python dependency** - Requires Python 3 installed

## Future Improvements

- [ ] Watch mode with smart caching
- [ ] Incremental rendering (only changed diagrams)
- [ ] Parallel diagram rendering
- [ ] Native binary (no Python dependency)
- [ ] Typst package integration

## How This Compares to WASM Plugin Attempt

We originally tried building a pure WASM plugin for Typst (see `../typst-d2-wasm/`), but it's **architecturally impossible** because:

1. D2 is written in Go
2. Go WASM requires JavaScript runtime (22 host functions)
3. Typst's plugin sandbox only provides 2 host functions
4. TinyGo can't compile D2 (hangs indefinitely)
5. Rust rewrite would take 6+ months and lose features

**This preprocessor approach:**
- ✅ Works today
- ✅ Full D2 features
- ✅ No filesystem clutter (data URIs)
- ✅ Simple Python script

## License

MIT

## Credits

- **D2**: https://github.com/terrastruct/d2
- **Typst**: https://github.com/typst/typst
