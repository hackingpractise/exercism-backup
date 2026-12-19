pub fn reverse(input: &str) -> String {
    let mut s = String::with_capacity(input.len());
    for c in input.chars() {
        s.push(c);
    }
    s
}
