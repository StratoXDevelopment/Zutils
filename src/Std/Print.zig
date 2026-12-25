// FINALLY I WROTE IT, IM NEW TO ZIG IF U FIND SOME ERRORS OR ANYTHING PLEASE LET ME KNOW

const std = @import("std");

pub fn print(comptime fmt: []const u8, args: anytype) void {
    var storage: [1024]u8 = undefined;
    var writer = std.Io.Writer.fixed(&storage);

    writer.print(fmt, args) catch return;

    var threaded: std.Io.Threaded = .init_single_threaded;

    const io = threaded.io();

    std.Io.File.stdout().writeStreamingAll(
        io,
        storage[0..writer.end],
    ) catch return;
}
