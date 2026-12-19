fn isAlphabetic(s: u8) bool {
    switch (s) {
        'A'...'Z' => return true,
        'a'...'z' => return true,
        else => return false,
    }
}
pub fn isIsogram(str: []const u8) bool {
    var seen: u26 = 0;
    for (str) |c| {
        if (!isAlphabetic(c)) continue;
        const bit = @as(u26, 1) << @intCast((c | 0b100000) - 'a');
        if (seen & bit != 0) return false;
        seen |= bit;
    }
    return true;
}
