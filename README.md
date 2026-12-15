# Swift BitField

Package for defining bit fields in Swift.

## Usage

Add SwiftBitField to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/hughbe/SwiftBitField", from: "1.0.2"),
],
targets: [
    .target(name: "MyTarget", dependencies: [.product(name: "BitField", package: "SwiftBitField")]),
]
```

Then `import BitField`. It needs Swift 5.9 or later, and builds in the Swift 6 language mode with Swift 6.

## Example

Use `getBit(_ index:)` to get the boolean value of a bit at a zero-based index into the raw value.

```swift
let field = BitField(rawValue: 0b10101010)
XCTAssertFalse(field.getBit(0))
XCTAssertTrue(field.getBit(1))
XCTAssertFalse(field.getBit(2))
XCTAssertTrue(field.getBit(3))
XCTAssertFalse(field.getBit(4))
XCTAssertTrue(field.getBit(5))
XCTAssertFalse(field.getBit(6))
XCTAssertTrue(field.getBit(7))
```

Use `getBit(offset:count:)` to get the integer value of a series of bit starting at a zero-based index into the raw value.

```swift
let field = BitField(rawValue: 0b10101010)
XCTAssertEqual(0b10101010, field.getBits(offset: 0, count: 8))
XCTAssertEqual(0b101, field.getBits(offset: 1, count: 3))
XCTAssertEqual(0b1010101, field.getBits(offset: 1, count: 7))
XCTAssertEqual(0b1, field.getBits(offset: 7, count: 1))
```
