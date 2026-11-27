# Typst D2 Plugin

Render D2 diagrams in Typst documents using streaming CLI output (no intermediate files).

## Features

- ✅ **Zero filesystem clutter** - SVG streams directly from D2 to Typst
- ✅ **Full D2 feature support** - All layouts (ELK, TALA, dagre), themes, sketch mode
- ✅ **Inline syntax** - D2 code embedded directly in `.typ` files
- ✅ **Simple API** - Single function with sensible defaults

## Requirements

- **D2 CLI** must be installed and in PATH: https://d2lang.com/tour/install

## Usage

```typst
#import "@local/d2:0.1.0": d2

#d2[
  x -> y -> z
]

#d2(layout: "elk", theme: 200, sketch: true)[
  direction: right
  
  client: Client {
    shape: person
  }
  
  server: Server {
    api: API
    db: Database {
      shape: cylinder
    }
  }
  
  client -> server.api: HTTPS
  server.api -> server.db: SQL
]
```

## API

```typst
#let d2(
  code,              // D2 diagram code (string)
  layout: "elk",     // Layout engine: "elk", "tala", "dagre"
  theme: none,       // Theme ID (0-200+) or none for default
  sketch: false,     // Enable hand-drawn sketch mode
  pad: none,         // Padding around diagram
  center: false,     // Center in viewbox
  scale: auto,       // Scale factor (auto or number)
)
```

## How It Works

1. D2 code is passed to `sys.cmd()` via stdin
2. D2 CLI renders to SVG and outputs to stdout
3. SVG bytes are captured and embedded with `image(bytes(svg), format: "svg")`
4. **No files are created** - entire pipeline is in-memory

## Installation

### Local Package

```bash
# Clone this repository
git clone <repo-url> ~/.local/share/typst/packages/local/d2/0.1.0

# Or create symlink
ln -s /path/to/this/dir ~/.local/share/typst/packages/local/d2/0.1.0
```

### Verify D2 Installation

```bash
d2 --version
echo "x -> y" | d2 - -
```

If D2 is not installed, follow: https://d2lang.com/tour/install

## Examples

See `tests/` directory for comprehensive examples.

## License

MIT
