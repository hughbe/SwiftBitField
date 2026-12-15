# ``BitField``

Read and write the individual bits of an integer.

## Overview

Binary formats often pack flags and small numbers into the bits of one integer. ``BitField/BitField`` reads and writes them by position, numbered from the least significant bit (bit 0).

```swift
var field = BitField<UInt8>(rawValue: 0b1010_1010)
field[1]                              // true
field.getBits(offset: 1, count: 3)    // 0b101
field[0] = true                       // rawValue is now 0b1010_1011
```

DataStream's `BitFieldReader` reads a bit field's bits in sequence.

## Topics

### Bit fields

- ``BitField/BitField``
