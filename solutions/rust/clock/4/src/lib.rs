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
        let total_min = (hours * 60) + minutes;

        Self {
            hours: modulus(total_min.div_euclid(60), 24),
            minutes: modulus(total_min, 60),
        }
        
    }

    pub fn add_minutes(&self, minutes: i32) -> Self {
        let total_min = self.hours * 60 + self.minutes + minutes;

        Self {
            hours: modulus(total_min.div_euclid(60), 24),
            minutes: modulus(total_min, 60),
        }
    }
}
#[inline]
const fn modulus(lhs: i32, rhs: i32) -> i32 {
    lhs.rem_euclid(rhs)
}

impl Display for Clock {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "{:0>2}:{:0>2}", self.hours, self.minutes)
    }
}
