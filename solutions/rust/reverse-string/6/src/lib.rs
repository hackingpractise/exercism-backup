pub fn reverse(input: &str) -> String {
    let mut s = String::with_capacity(input.len());
    if input.is_empty() {
        return s;
    }
    let chars = input.as_bytes();
    let mut i = input.len();
    while i > 0 {
        i -= 1;
        s.push(chars[i] as char);
    }
    s
}
