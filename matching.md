Angle has different types of matching

### type matching
 see [[type inference]]

### Match by type name:
Merge the concept of type and variable (name) in simple functions:

```angle
To assign a photo to a contact:
contact.image = photo
```
Here both photo and contact act as matching types and as variable identifiers. What sounds pretty complicated is very obvious in code (see above). 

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