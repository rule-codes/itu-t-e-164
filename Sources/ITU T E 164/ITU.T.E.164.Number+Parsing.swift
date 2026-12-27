extension ITU.T.E.`164`.Number {
    public init(_ text: some StringProtocol) throws(ITU.T.E.`164`.Number.Error) {
        var digits: [UInt8] = []
        digits.reserveCapacity(ITU.T.E.`164`.maximumDigits)
        var plus = false
        var scalars = Self.scalars(of: text).makeIterator()
        while let scalar = scalars.next() {
            if let digit = Self.digit(scalar) {
                digits.append(digit)
            } else if scalar == "+" {
                guard !plus, digits.isEmpty else { throw .plusSign }
                plus = true
            } else if scalar == "(", !digits.isEmpty {
                var ahead = scalars
                if ahead.next() == "0", ahead.next() == ")" { scalars = ahead }
            } else {
                switch scalar {
                case " ", ".", "-", "(", ")": break
                default: throw .character(scalar)
                }
            }
        }
        guard !digits.isEmpty else { throw .empty }
        guard digits.count <= ITU.T.E.`164`.maximumDigits else { throw .length(digits.count) }
        guard let country = ITU.T.E.`164`.Country.Code.prefix(of: digits) else { throw .countryCode }
        try self.init(country: country, national: digits.dropFirst(country.digits))
    }
}
