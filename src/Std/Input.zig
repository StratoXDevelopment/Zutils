
// this file code is written by me but chatgpt highly guided me what to do and im new to zig forgive me for using chatgpt


const std = @import("std");

pub fn input(
    allocator: std.mem.Allocator,
    reader: *std.Io.File.Reader,
) ![]u8 {
    var line: std.Io.Writer.Allocating = .init(allocator);
    defer line.deinit();

    // Read until newline or EOF.
    const bytes_read = try reader.interface.streamDelimiterEnding(
        &line.writer,
        '\n',
    );

    // Check whether we stopped because of a newline.
    if (reader.interface.peekByte()) |next| {
        if (next == '\n') {
            reader.interface.toss(1);
        }
    } else |_| {
        // EOF with no input at all.
        if (bytes_read == 0) {
            return error.EndOfStream;
        }
    }

    // Remove Windows carriage return.
    if (line.writer.end > 0 and
        line.writer.buffer[line.writer.end - 1] == '\r')
    {
        line.shrinkRetainingCapacity(line.writer.end - 1);
    }

    // Give the allocated string to the caller.
    return try line.toOwnedSlice();
}
