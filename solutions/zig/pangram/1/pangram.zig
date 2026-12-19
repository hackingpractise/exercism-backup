pub fn isAlphabetic(c: u8) bool {
    switch (c) {
        'A'...'Z' => return true,
        'a'...'z' => return true,
        else => return false,
    }
}
pub fn isPangram(str: []const u8) bool {
    if (str.len < 26) return false;
    var seen: u26 = 0;

    for (str) |c| {
        if (!isAlphabetic(c)) continue;
        const bit = @as(u26, 1) << @intCast((c | 0x20) - 'a');
        seen |= bit;
        if (seen == 0x3FFFFFF) return true;
    }
    if (seen == 0x3FFFFFF) return true;
    return false;
}
