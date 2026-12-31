const std = @import("std");
const simd = std.simd;

const block_len = simd.suggestVectorLength(u8) orelse 8;
const Block = @Vector(block_len, u8);

/// Returns a bit mask of the letters in the `Block`.
/// If the letter repeats it returns null.
fn letterMask(block: Block) ?u32 {
    const lowered: Block = block | @as(Block, @splat(0x20));
    const indices = @min(lowered -% @as(Block, @splat('a')), @as(Block, @splat(26)));
    const bits = @as(@Vector(block_len, u32), @splat(1)) << @intCast(indices);
    const mask: u32 = @reduce(.Or, bits) & (1 << 26) - 1;
    const letter_count = simd.countTrues(indices != @as(Block, @splat(26)));
    if (@popCount(mask) != letter_count) return null;
    return mask;
}

pub fn isIsogram(str: []const u8) bool {
    var seen: u32 = 0;
    var i: usize = 0;

    while (i + block_len <= str.len) : (i += block_len) {
        const m = letterMask(str[i..][0..block_len].*) orelse return false;
        if (seen & m != 0) return false;
        seen |= m;
    }

    var p: [block_len]u8 = @splat(0);
    @memcpy(p[0 .. str.len - i], str[i..]);
    const m = letterMask(p) orelse return false;
    return seen & m == 0;
}
