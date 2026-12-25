# Zutils

Hey! This is **Zutils**, a small project I'm making while learning Zig.

## Goal

My goal is to build a collection of simple and useful functions that make everyday coding in Zig a bit easier. I'm still learning, so I'll keep adding things as I go.

## What it has

- `print()` - prints text
- `input()` - reads user input
- More stuff will be added later.

## Example

### Print

```zig
const zutils = @import("zutils");

pub fn main() void {
    zutils.print("Hello, World!\n", .{});
}
```

### Input

```zig
const std = @import("std");
const zutils = @import("zutils");

pub fn main(init: std.process.Init) !void {
    var stdin_buffer: [1024]u8 = undefined;

    var stdin_reader = std.Io.File.stdin().readerStreaming(
        init.io,
        &stdin_buffer,
    );

    zutils.print("Enter your name: ", .{});

    const name = try zutils.input(init.gpa, &stdin_reader);
    defer init.gpa.free(name);

    zutils.print("Hello, {s}!\n", .{name});
}
```

## Installation

```bash
zig fetch --save git+https://github.com/StratoXDevelopment/Zutils
```

## Requirements

- Zig 0.17.1

---

Still working on it, so things might change!