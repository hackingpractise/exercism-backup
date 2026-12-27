pub fn reverse(input: &str) -> String {
    let mut buffer = Vec::with_capacity(input.len());
    let s = input.as_bytes();
    let len = input.len();
    let mut i = len;
    let mut end = len;
    let dest: *mut u8 = buffer.as_mut_ptr();

    while (i > 0) {
        i -= 1;
        unsafe {
            if (s.get_unchecked(i) & 0xC0 == 0x80) {
                continue;
            }
        }
        unsafe {
            std::ptr::copy(s.as_ptr().add(i), dest.add(len - 1 - i), end - i);
        }
        end = i;
    }
    unsafe { buffer.set_len(len) };

    return unsafe { String::from_utf8_unchecked(buffer) };
}
