To match a [[list]] of items against criteria, we could adopt the beautiful [[Rust]] syntax:

[[https://doc.rust-lang.org/std/keyword.match.html]]
```rust
fn value_in_cents(coin: Coin) -> u8 {
    match coin {
        Coin::Penny => 1,
        Coin::Nickel => 5,
        Coin::Dime => 10,
        Coin::Quarter => 25,
    }
}
```