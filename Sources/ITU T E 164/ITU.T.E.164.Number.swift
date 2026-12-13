extension ITU.T.E.`164` {
    @frozen public struct Number: Sendable, Hashable, CustomStringConvertible {
        public let country: ITU.T.E.`164`.Country.Code

        public let nationalSignificantNumber: String

        public init(
            country: ITU.T.E.`164`.Country.Code,
            nationalSignificantNumber: some StringProtocol
        ) throws(ITU.T.E.`164`.Number.Error) {
            let utf8 = nationalSignificantNumber.utf8
            var digits: [UInt8] = []
            digits.reserveCapacity(ITU.T.E.`164`.maximumDigits + 1)
            var index = utf8.startIndex
            while index != utf8.endIndex {
                let byte = utf8[index]
                guard Self.digit(byte) != nil else { throw .character(Self.scalar(utf8[index...])) }
                digits.append(byte)
                utf8.formIndex(after: &index)
            }
            try self.init(country: country, national: digits[...])
        }

        init(
            country: ITU.T.E.`164`.Country.Code,
            national digits: ArraySlice<UInt8>
        ) throws(ITU.T.E.`164`.Number.Error) {
            guard !digits.isEmpty else { throw .nationalSignificantNumber }
            let count = country.digits + digits.count
            guard count <= ITU.T.E.`164`.maximumDigits else { throw .length(count) }
            self.country = country
            self.nationalSignificantNumber = String(decoding: digits, as: UTF8.self)
        }
    }
}

extension ITU.T.E.`164`.Number {
    public var description: String {
        "+" + self.country.description + self.nationalSignificantNumber
    }

    public var digits: Int {
        self.country.digits + self.nationalSignificantNumber.utf8.count
    }
}

extension ITU.T.E.`164`.Number {
    static func digit(_ byte: UInt8) -> UInt8? {
        guard byte >= UInt8(ascii: "0"), byte <= UInt8(ascii: "9") else { return nil }
        return byte - UInt8(ascii: "0")
    }

    static func scalar(_ bytes: some Swift.Sequence<UInt8>) -> Unicode.Scalar {
        var iterator = bytes.makeIterator()
        var decoder = UTF8()
        guard case .scalarValue(let scalar) = decoder.decode(&iterator) else { return "\u{FFFD}" }
        return scalar
    }
}
