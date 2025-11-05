package money

import "core:testing"

@(test)
can_add_amounts :: proc(t: ^testing.T) {
	result := add_money(5, 3)
	testing.expectf(
		t,
		result == 10,
		"expected result to be %v, got %v",
		10,
		result,
	)
}
