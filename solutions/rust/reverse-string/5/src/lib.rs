pub fn reverse(input: &str) -> String {
    let mut s = String::with_capacity(input.len());
    if input.is_empty() {
        return s;
    }
    let chars = input.as_bytes();
    let mut i = input.len() - 1;
    while i >= 0 {
        s.push(chars[i] as char);
        i -= 1;
    }
    s
}
