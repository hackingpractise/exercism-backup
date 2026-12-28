const std = @import("std");
const mem = std.mem;

pub fn toRna(allocator: mem.Allocator, dna: []const u8) mem.Allocator.Error![]const u8 {
    var buffer = try allocator.alloc(u8, dna.len);
    var i: usize = 0;

    for (dna) |d| {
        switch (d) {
            'G' => buffer[i] = 'C',
            'C' => buffer[i] = 'G',
            'A' => buffer[i] = 'U',
            'T' => buffer[i] = 'A',
            else => unreachable,
        }
        i += 1;
    }
    return buffer;
}
