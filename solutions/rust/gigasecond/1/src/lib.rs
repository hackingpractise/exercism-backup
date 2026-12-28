use time::PlainDateTime as DateTime;
use time::SignedDuration;
use time::ext::NumericalDuration;

// Returns a DateTime one billion seconds after start.
pub fn after(start: DateTime) -> DateTime {
    let duration: SignedDuration = 1e9.seconds();
    return start.checked_add(duration).unwrap();
}
