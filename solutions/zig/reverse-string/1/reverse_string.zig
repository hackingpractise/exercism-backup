/// Writes a reversed copy of `s` to `buffer`.
pub fn reverse(buffer: []u8, s: []const u8) []u8 {
    var i = s.len;
    var end = s.len;

    while (i > 0) {
        i -= 1;
        if (s[i] & 0xC0 == 0x80) continue;

        @memcpy(buffer[s.len - end .. s.len - i], s[i..end]);

        end = i;
    }
    return buffer[0..s.len];
}
