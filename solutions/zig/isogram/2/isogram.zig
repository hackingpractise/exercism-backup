fn isAlphabetic(s: u8) bool {
    switch (s) {
        'A'...'Z' => return true,
        'a'...'z' => return true,
        else => return false,
    }
}
fn to_lower_case(c: u8) u8 {
    switch (c) {
        'A'...'Z' => return c - 'A' + 'a',
        else => return c,
    }
}
pub fn isIsogram(str: []const u8) bool {
    for (str, 0..) |c, i| {
        var l = @as(usize, i);
        while (l + 1 < str.len) : (l += 1) {
            if (!isAlphabetic(c)) continue;
            if (to_lower_case(c) == to_lower_case(str[l + 1])) return false;
        }
    }
    return true;
}
