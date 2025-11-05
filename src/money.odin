package money

import "core:math"

Money_Error :: enum {
	Nil,
	CurrencyMismatch,
	EmptyMonies,
}

Amount :: distinct i64

Money :: struct {
	amount:   Amount,
	currency: Currency,
}

new :: proc(amount: i64, code: string) -> Money {
	return Money{amount = Amount(amount), currency = get_currency(code)}
}

new_from_float :: proc(amount: f64, code: string) -> Money {
	n := f16(get_currency(code).fraction)
	currency_decimals := i64(math.pow10(n))
	return new(currency_decimals, code)
}

is_same_currency :: proc(m, om: Money) -> bool {
	return is_currency_equal(m.currency, om.currency)
}

assert_is_same_currency :: proc(m, om: Money) -> Money_Error {
	if !is_same_currency(m, om) {
		return .CurrencyMismatch
	}
	return .Nil
}

@(private = "file")
compare :: proc(m, om: Money) -> int {
	if m.amount > om.amount {
		return 1
	}
	if m.amount < om.amount {
		return -1
	}
	return 0
}

equals :: proc(m, om: Money) -> (bool, Money_Error) {
	if err := assert_is_same_currency(m, om); err != .Nil {
		return false, err
	}
	return compare(m, om) == 0, .Nil
}

greater_than :: proc(m, om: Money) -> (bool, Money_Error) {
	if err := assert_is_same_currency(m, om); err != .Nil {
		return false, err
	}
	return compare(m, om) == 1, .Nil
}

greater_than_or_equal :: proc(m, om: Money) -> (bool, Money_Error) {
	if err := assert_is_same_currency(m, om); err != .Nil {
		return false, err
	}
	return compare(m, om) >= 0, .Nil
}

less_than :: proc(m, om: Money) -> (bool, Money_Error) {
	if err := assert_is_same_currency(m, om); err != .Nil {
		return false, err
	}
	return compare(m, om) == -1, .Nil
}

less_than_or_equal :: proc(m, om: Money) -> (bool, Money_Error) {
	if err := assert_is_same_currency(m, om); err != .Nil {
		return false, err
	}
	return compare(m, om) <= 0, nil
}


is_zero :: proc(m: Money) -> bool {
	return m.amount == 0
}

is_positive :: proc(m: Money) -> bool {
	return m.amount > 0
}

is_negative :: proc(m: Money) -> bool {
	return m.amount < 0
}

absolute :: proc(m: Money) -> Money {
	return {amount = absolute_money(m.amount), currency = m.currency}
}

negative :: proc(m: Money) -> Money {
	return {amount = negative_money(m.amount), currency = m.currency}
}

add :: proc(ms: ..Money) -> (Money, Money_Error) {
	if len(ms) == 0 {
		return {}, .EmptyMonies
	}
	k := new(0, ms[0].currency.code)
	for m in ms {
		if err := assert_is_same_currency(k, m); err != .Nil {
			return {}, err
		}
		k.amount = add_money(k.amount, m.amount)
	}
	return k, .Nil
}

subtract :: proc(ms: ..Money) -> (Money, Money_Error) {
    if len(ms) == 0 {
		return {}, .EmptyMonies
	}
	k := new(0, ms[0].currency.code)
	for m in ms {
		if err := assert_is_same_currency(k, m); err != .Nil {
			return {}, err
		}
		k.amount = subtract_money(k.amount, m.amount)
	}
	return k, .Nil
}
