# Money (WIP)

**Odin money** provides ability to work with [monetary value using a currency's smallest unit](https://martinfowler.com/eaaCatalog/money.html).
This package provides basic and precise Money operations such as rounding, splitting and allocating.  Monetary values should not be stored as floats due to small rounding differences.

Inspirations are from [go-money](github.com/Rhymond/go-money) to practice Odin. _i'm still having a hard time understanding memory management_

```odin
package main 

import "core:fmt"
import "collections:money"

main :: proc(){
    m1 := money.Money{100, money.USD}
    m2 := money.Money{100, money.USD}
    m1 = money.add(m1,m2)
    fmt.printfln("$100 + $100 = %v", m1)
}
```