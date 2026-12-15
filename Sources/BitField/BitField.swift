//
//  BitField.swift
//
//
//  Created by Hugh Bellamy on 11/11/2020.
//

/// An integer read and written as individual bits, numbered from the least significant (bit 0).
///
/// ```swift
/// var field = BitField<UInt8>(rawValue: 0b1010_1010)
/// field[1]                              // true
/// field.getBits(offset: 1, count: 3)    // 0b101
/// field[0] = true                       // rawValue is now 0b1010_1011
/// ```
///
/// Bit indexes, offsets and counts outside the integer's width are programming errors, and trap.
public struct BitField<T> where T: FixedWidthInteger {
    /// The integer holding the bits.
    public var rawValue: T
    
    /// Creates a bit field over an integer.
    public init(rawValue: T) {
        self.rawValue = rawValue
    }
    
    /// The bit at a zero-based index, counting from the least significant bit.
    public subscript(_ index: Int) -> Bool {
        get { getBit(index) }
        set { setBit(index, value: newValue) }
    }
    
    /// Returns whether the bit at a zero-based index, counting from the least significant bit, is set.
    public func getBit(_ index: Int) -> Bool {
        precondition(index >= 0 && index < T.bitWidth)
        return ((rawValue & (1 << index)) >> index) != 0
    }
    
    /// Sets or clears the bit at a zero-based index, counting from the least significant bit.
    public mutating func setBit(_ index: Int, value: Bool) {
        precondition(index >= 0 && index < T.bitWidth)
        
        if value {
            rawValue |= 1 << index
        } else {
            rawValue &= ~(1 << index)
        }
    }
    
    /// Returns `count` bits starting at bit `offset`, shifted down so that bit `offset` becomes bit 0.
    public func getBits(offset: Int, count: Int) -> T {
        precondition(offset >= 0 && offset < T.bitWidth)
        precondition(count > 0 && offset + count <= T.bitWidth)
        
        var bitMask: T = 1
        for i in 0..<count {
            bitMask |= 1 << i
        }

        return (rawValue >> offset) & bitMask
    }
}

extension BitField: Sendable where T: Sendable {}
