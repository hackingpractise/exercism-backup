pub fn score(s: []const u8) u32 {
    var score_now: u32 = 0;
    for (s) |c| {
        score_now += calScore(c);
    }
    return score_now;
}
inline fn calScore(c: u8) u32 {
    const uppercase: u8 = 0b1111_1111 - ('a' - 'A');
    return switch (c & uppercase) {
        'A', 'E', 'I', 'O', 'U', 'L', 'N', 'R', 'S', 'T' => 1,
        'D', 'G' => 2,
        'B', 'C', 'M', 'P' => 3,
        'F', 'H', 'V', 'W', 'Y' => 4,
        'K' => 5,
        'J', 'X' => 8,
        'Q', 'Z' => 10,
        else => 0,
    };
}
