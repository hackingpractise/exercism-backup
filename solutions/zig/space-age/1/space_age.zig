pub const Planet = enum {
    mercury,
    venus,
    earth,
    mars,
    jupiter,
    saturn,
    uranus,
    neptune,

    pub fn age(self: Planet, seconds: usize) f64 {
        const orbital_period_ret_earth: f64 =
            switch (self) {
                .mercury => 0.2408467,
                .venus => 0.61519726,
                .earth => 1.0,
                .mars => 1.8808158,
                .jupiter => 11.862615,
                .saturn => 29.447498,
                .uranus => 84.016846,
                .neptune => 164.79132,
            };
        const earth_years: f64 = @as(f64, @floatFromInt(seconds)) / 31_557_600.0;
        return earth_years / orbital_period_ret_earth;
    }
};
