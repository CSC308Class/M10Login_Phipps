import UIKit

/*
 Logical Operator: AND (&&), OR (||), NOT (!)
 */

true && true
true && false
false && false
false && true
true || true
true || false
false || true
false || false

!true
!false

// Ternary
// condition ? valueIftrue: valueIffalse

let age: Int = 19
if age >= 19{
    print("adult")
}
else{
    print("child")
}

let result: String = age >= 19 ? "adult" : "child"
print(result)
