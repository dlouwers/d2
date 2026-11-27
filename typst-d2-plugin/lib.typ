// D2 diagram renderer for Typst
// Streams D2 CLI output directly without intermediate files

#let d2(
  code,
  layout: "elk",
  theme: none,
  sketch: false,
  pad: none,
  center: false,
  scale: auto,
) = {
  // Build D2 command arguments
  let args = ("d2",)
  
  // Layout engine
  if layout != "elk" {
    args.push("--layout=" + layout)
  }
  
  // Theme
  if theme != none {
    args.push("--theme=" + str(theme))
  }
  
  // Sketch mode
  if sketch {
    args.push("--sketch")
  }
  
  // Center in viewbox
  if center {
    args.push("--center")
  }
  
  // Scale
  if scale != auto {
    args.push("--scale=" + str(scale))
  }
  
  // Input from stdin, output to stdout
  args.push("-")
  args.push("-")
  
  // Execute D2 and capture SVG output
  let result = sys.cmd(..args, stdin: code)
  
  // Check for errors
  if result.stderr.len() > 0 {
    panic("D2 error: " + result.stderr)
  }
  
  // Parse and embed SVG
  let svg-bytes = bytes(result.stdout)
  
  // Wrap in image with optional padding
  if pad != none {
    box(
      image(svg-bytes, format: "svg"),
      inset: pad
    )
  } else {
    image(svg-bytes, format: "svg")
  }
}
