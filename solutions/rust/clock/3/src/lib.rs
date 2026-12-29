use std::fmt::Display;

/// What it does is keep track of time within 24 hours
/// Any overflow is not accounted
/// Implements basic traits.
#[derive(Debug, PartialEq, Eq, PartialOrd, Ord, Clone, Copy)]
pub struct Clock {
    hours: i32,
    minutes: i32,
}

impl Clock {
    pub fn new(hours: i32, minutes: i32) -> Self {
        let hours = modulus((hours + minutes / 60), 24);
        let minutes = modulus(minutes, 60);
        Self { hours, minutes }
    }

    pub fn add_minutes(&self, minutes: i32) -> Self {
        let sum = self.minutes + minutes;
        let hours = modulus((self.hours + sum / 60), 24);
        let minutes = modulus(sum, 60);

        Self { hours, minutes }
    }
}

fn modulus(rhs: i32, lhs: i32) -> i32 {
    let ans = rhs % lhs;
    if (ans.is_negative()) {
        return lhs - ans.abs();
    } else {
        return ans;
    }
}

impl Display for Clock {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{:0>2}:{:0>2}", self.hours, self.minutes)
    }
}
