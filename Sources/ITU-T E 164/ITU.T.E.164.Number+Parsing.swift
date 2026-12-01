extension ITU.T.E.`164`.Number {
    /// Reads a written international number, such as `+31 (0)20 123 4567`.
    ///
    /// The text holds digits, at most one `+` before the first digit, and the separators space,
    /// `.`, `-`, `(` and `)`. A `(0)` after the first digit is a trunk prefix written for
    /// national callers, and is left out. The digits start with the country code, with or
    /// without the `+`.
    public init(_ text: some StringProtocol) throws(ITU.T.E.`164`.Number.Error) {
        let scalars = Array(text.unicodeScalars)
        var digits: [UInt8] = []
        var plus = false
        var index = 0
        while index < scalars.count {
            let scalar = scalars[index]
            if let digit = Self.digit(scalar) {
                digits.append(digit)
            } else if scalar == "+" {
                guard !plus, digits.isEmpty else { throw .plusSign }
                plus = true
            } else if scalar == "(", !digits.isEmpty, index + 2 < scalars.count,
                scalars[index + 1] == "0", scalars[index + 2] == ")"
            {
                index += 2
            } else if !Self.separators.contains(scalar) {
                throw .character(scalar)
            }
            index += 1
        }
        guard !digits.isEmpty else { throw .empty }
        guard digits.count <= ITU.T.E.`164`.maximumDigits else { throw .length(digits.count) }
        guard let country = ITU.T.E.`164`.Country.Code.prefix(of: digits) else { throw .countryCode }
        try self.init(country: country, national: Array(digits.dropFirst(country.digits)))
    }

    private static let separators: Set<Unicode.Scalar> = [" ", ".", "-", "(", ")"]
}
