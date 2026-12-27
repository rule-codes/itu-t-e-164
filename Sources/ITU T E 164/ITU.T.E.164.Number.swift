extension ITU.T.E.`164` {
    @frozen public struct Number: Hashable, CustomStringConvertible {
        public let country: ITU.T.E.`164`.Country.Code

        public let nationalSignificantNumber: String

        public init(
            country: ITU.T.E.`164`.Country.Code,
            nationalSignificantNumber: some StringProtocol
        ) throws(ITU.T.E.`164`.Number.Error) {
            var digits: [UInt8] = []
            digits.reserveCapacity(ITU.T.E.`164`.maximumDigits)
            for scalar in Self.scalars(of: nationalSignificantNumber) {
                guard let digit = Self.digit(scalar) else { throw .character(scalar) }
                digits.append(digit)
            }
            try self.init(country: country, national: ArraySlice(digits))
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
    static func scalars(of text: some StringProtocol) -> some Swift.Sequence<Unicode.Scalar> {
        text.unicodeScalars
    }

    static func digit(_ scalar: Unicode.Scalar) -> UInt8? {
        guard scalar >= "0", scalar <= "9" else { return nil }
        return UInt8(exactly: scalar.value)
    }
}
