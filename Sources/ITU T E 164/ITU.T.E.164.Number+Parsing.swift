extension ITU.T.E.`164`.Number {
    public init(_ text: some StringProtocol) throws(ITU.T.E.`164`.Number.Error) {
        let utf8 = text.utf8
        var digits: [UInt8] = []
        digits.reserveCapacity(ITU.T.E.`164`.maximumDigits + 1)
        var plus = false
        var index = utf8.startIndex
        while index != utf8.endIndex {
            let byte = utf8[index]
            if Self.digit(byte) != nil {
                digits.append(byte)
            } else if byte == UInt8(ascii: "+") {
                guard !plus, digits.isEmpty else { throw .plusSign }
                plus = true
            } else if byte == UInt8(ascii: "("), !digits.isEmpty,
                let zero = utf8.index(index, offsetBy: 1, limitedBy: utf8.endIndex), zero != utf8.endIndex,
                let close = utf8.index(zero, offsetBy: 1, limitedBy: utf8.endIndex), close != utf8.endIndex,
                utf8[zero] == UInt8(ascii: "0"), utf8[close] == UInt8(ascii: ")")
            {
                index = close
            } else if !Self.isSeparator(byte) {
                throw .character(Self.scalar(utf8[index...]))
            }
            utf8.formIndex(after: &index)
        }
        guard !digits.isEmpty else { throw .empty }
        guard digits.count <= ITU.T.E.`164`.maximumDigits else { throw .length(digits.count) }
        guard let country = ITU.T.E.`164`.Country.Code.prefix(of: digits) else { throw .countryCode }
        try self.init(country: country, national: digits.dropFirst(country.digits))
    }

    private static func isSeparator(_ byte: UInt8) -> Bool {
        switch byte {
        case UInt8(ascii: " "), UInt8(ascii: "."), UInt8(ascii: "-"), UInt8(ascii: "("), UInt8(ascii: ")"): true
        default: false
        }
    }
}
