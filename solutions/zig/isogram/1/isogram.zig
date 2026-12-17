fn contain(c: u8, s: []const u8) bool {
    for (s) |x| {
        if (x == c) {
            return true;
        }
    }
    return false;
}
fn to_lower_case(c: u8) u8 {
    switch (c) {
        'A' => return 'a',
        'B' => return 'b',
        'C' => return 'c',
        'D' => return 'd',
        'E' => return 'e',
        'F' => return 'f',
        'G' => return 'g',
        'H' => return 'h',
        'I' => return 'i',
        'J' => return 'j',
        'K' => return 'k',
        'L' => return 'l',
        'M' => return 'm',
        'N' => return 'n',
        'O' => return 'o',
        'P' => return 'p',
        'Q' => return 'q',
        'R' => return 'r',
        'S' => return 's',
        'T' => return 't',
        'U' => return 'u',
        'V' => return 'v',
        'W' => return 'w',
        'X' => return 'x',
        'Y' => return 'y',
        'Z' => return 'z',
        else => return c,
    }
}
pub fn isIsogram(str: []const u8) bool {
    const exeption = " -";
    for (str, 0..) |c, i| {
        var l = @as(usize, i);
        while (l + 1 < str.len) : (l += 1) {
            const b: bool = contain(c, exeption);
            if (b) {
                continue;
            }
            if (to_lower_case(c) == to_lower_case(str[l + 1])) {
                return false;
            }
        }
    }
    return true;
}
