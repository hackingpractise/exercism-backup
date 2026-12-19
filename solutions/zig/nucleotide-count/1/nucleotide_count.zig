pub const NucleotideError = error{Invalid};

pub const Counts = struct {
    a: u32,
    c: u32,
    g: u32,
    t: u32,
};

pub fn countNucleotides(s: []const u8) NucleotideError!Counts {
    var count: Counts = .{ .a = 0, .c = 0, .g = 0, .t = 0 };
    for (s) |c| {
        switch (c) {
            'A' => count.a += @as(u32, 1),
            'C' => count.c += @as(u32, 1),
            'G' => count.g += @as(u32, 1),
            'T' => count.t += @as(u32, 1),
            else => return NucleotideError.Invalid,
        }
    }
    return count;
}
