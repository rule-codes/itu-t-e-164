extension ITU.T.E.`164` {
    /// An international number: an assigned country code and a national significant number,
    /// at most 15 digits in all.
    ///
    /// The national significant number is not checked against the national numbering plan of
    /// its country.
    public struct Number: Sendable, Hashable, CustomStringConvertible {
        /// The country code.
        public let country: ITU.T.E.`164`.Country.Code

        /// The national significant number: one or more ASCII digits, without a trunk prefix.
        public let nationalSignificantNumber: String

        /// The number from its country code and its national significant number.
        ///
        /// `nationalSignificantNumber` holds ASCII digits only. Separators are refused here;
        /// use `init(_:)` to read a written number.
        public init(
            country: ITU.T.E.`164`.Country.Code,
            nationalSignificantNumber: some StringProtocol
        ) throws(ITU.T.E.`164`.Number.Error) {
            let bytes = Array(nationalSignificantNumber.utf8)
            var digits: [UInt8] = []
            for (index, byte) in bytes.enumerated() {
                guard let digit = Self.digit(byte) else { throw .character(Self.scalar(bytes[index...])) }
                digits.append(digit)
            }
            try self.init(country: country, national: digits)
        }

        init(
            country: ITU.T.E.`164`.Country.Code,
            national digits: [UInt8]
        ) throws(ITU.T.E.`164`.Number.Error) {
            guard !digits.isEmpty else { throw .nationalSignificantNumber }
            let count = country.digits + digits.count
            guard count <= ITU.T.E.`164`.maximumDigits else { throw .length(count) }
            self.country = country
            self.nationalSignificantNumber = String(
                decoding: digits.map { $0 + UInt8(ascii: "0") },
                as: UTF8.self
            )
        }
    }
}

extension ITU.T.E.`164`.Number {
    /// The international form: `+`, the country code and the national significant number,
    /// with no separators, for example `+31201234567`.
    public var description: String {
        "+" + self.country.description + self.nationalSignificantNumber
    }

    /// The number of digits, country code included: at most 15.
    public var digits: Int {
        self.country.digits + self.nationalSignificantNumber.utf8.count
    }
}

extension ITU.T.E.`164`.Number {
    /// The value of an ASCII digit, or nil for any other byte.
    static func digit(_ byte: UInt8) -> UInt8? {
        guard byte >= UInt8(ascii: "0"), byte <= UInt8(ascii: "9") else { return nil }
        return byte - UInt8(ascii: "0")
    }

    /// The scalar whose UTF-8 encoding starts `bytes`, which a string's UTF-8 view gave.
    static func scalar(_ bytes: ArraySlice<UInt8>) -> Unicode.Scalar {
        var iterator = bytes.makeIterator()
        var decoder = UTF8()
        guard case .scalarValue(let scalar) = decoder.decode(&iterator) else { return "\u{FFFD}" }
        return scalar
    }
}
