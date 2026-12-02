Leap :: {}.{
	is_leap_year : I64 -> Bool
	is_leap_year = |year| {
        rule_a = is_divisible_by(year, 4) and !is_divisible_by(year, 100)
        rule_b = is_divisible_by(year, 100) and is_divisible_by(year, 400)
        
		rule_a or rule_b
	}

    is_divisible_by : I64, I64 -> Bool
    is_divisible_by = |number, divisor| {
        number % divisor == 0
    }
}
