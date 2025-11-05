package money

import "core:math"

add_money :: proc(a, b: Amount) -> Amount {
	return a + b
}

subtract_money :: proc(a, b: Amount) -> Amount {
	return a - b
}

multiply_money :: proc(a: Amount, m: i64) -> Amount {
	return a * Amount(m)
}

divide_money :: proc(a: Amount, d: i64) -> Amount {
	return a / Amount(d)
}

modulus_money :: proc(a: Amount, d: i64) -> Amount {
	return a % Amount(d)
}

allocate_money :: proc(a: Amount, r, s: i64) -> Amount {
	if a == 0 || s == 0 {
		return 0
	}
	return a * Amount(r) / Amount(s)
}

absolute_money :: proc(a: Amount) -> Amount {
	if a < 0 {
		return -a
	}
	return a
}

negative_money :: proc(a: Amount) -> Amount {
	if a > 0 {
		return -a
	}
	return a
}

round_money :: proc(a: Amount, e: int) -> Amount {
	a := a
	if a == 0 {
		return 0
	}
	absam := absolute_money(a)
	exp := Amount(math.pow(10, f64(e)))
	m := absam % exp
	if m > (exp / 2) {
		absam += exp
	}
	absam = (absam / exp) * exp

	if a < 0 {
		a = -absam
	} else {
		a = absam
	}
	return a
}
