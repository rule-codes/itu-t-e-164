extension ITU.T.E.`164`.Country {
    /// A country code that E.164 has assigned: one, two or three digits.
    ///
    /// Besides geographic areas, E.164 assigns country codes to global services and networks,
    /// such as 800 for International Freephone and 882 for international networks. Those are
    /// country codes too.
    public struct Code: Sendable, Hashable, Comparable, CustomStringConvertible {
        /// The country code as a number, for example 31.
        public let value: UInt16

        /// The assigned country code `value`, or nil when E.164 has not assigned it.
        public init?(_ value: UInt16) {
            guard Self.values.contains(value) else { return nil }
            self.value = value
        }
    }
}

extension ITU.T.E.`164`.Country.Code {
    /// The number of digits of the country code: 1, 2 or 3.
    public var digits: Int {
        self.value < 10 ? 1 : self.value < 100 ? 2 : 3
    }

    /// The country code in decimal, without a `+`, for example `31`.
    public var description: String { String(self.value) }

    public static func < (lhs: Self, rhs: Self) -> Bool { lhs.value < rhs.value }
}

extension ITU.T.E.`164`.Country.Code {
    /// Every assigned country code, in ascending order.
    public static let assigned: [Self] = values.sorted().map { Self(unchecked: $0) }

    private init(unchecked value: UInt16) {
        self.value = value
    }

    /// The assigned country code that starts `digits`, whose elements are 0 to 9.
    ///
    /// Country codes are prefix-free, so at most one matches. No country code starts with 0.
    static func prefix(of digits: [UInt8]) -> Self? {
        guard let first = digits.first, first != 0 else { return nil }
        var value: UInt16 = 0
        for digit in digits.prefix(3) {
            value = value * 10 + UInt16(digit)
            if let code = Self(value) { return code }
        }
        return nil
    }
}

extension ITU.T.E.`164`.Country.Code {
    /// The country codes of the List of ITU-T Recommendation E.164 assigned country codes,
    /// Annex to ITU Operational Bulletin No. 1114 (15 December 2016). Shared codes of global
    /// services, networks and trials are in it. Codes the list marks spare or reserved, such as
    /// 379, are not, with one exception: 970, which the list reserves for the Palestinian
    /// Authority, is in, because numbers starting +970 are in use.
    static let values: Set<UInt16> = [
        1,
        20, 27,
        211, 212, 213, 216, 218,
        220, 221, 222, 223, 224, 225, 226, 227, 228, 229,
        230, 231, 232, 233, 234, 235, 236, 237, 238, 239,
        240, 241, 242, 243, 244, 245, 246, 247, 248, 249,
        250, 251, 252, 253, 254, 255, 256, 257, 258,
        260, 261, 262, 263, 264, 265, 266, 267, 268, 269,
        290, 291, 297, 298, 299,
        30, 31, 32, 33, 34, 36, 39,
        350, 351, 352, 353, 354, 355, 356, 357, 358, 359,
        370, 371, 372, 373, 374, 375, 376, 377, 378,
        380, 381, 382, 383, 385, 386, 387, 388, 389,
        40, 41, 43, 44, 45, 46, 47, 48, 49,
        420, 421, 423,
        51, 52, 53, 54, 55, 56, 57, 58,
        500, 501, 502, 503, 504, 505, 506, 507, 508, 509,
        590, 591, 592, 593, 594, 595, 596, 597, 598, 599,
        60, 61, 62, 63, 64, 65, 66,
        670, 672, 673, 674, 675, 676, 677, 678, 679,
        680, 681, 682, 683, 685, 686, 687, 688, 689,
        690, 691, 692,
        7,
        81, 82, 84, 86,
        800, 808,
        850, 852, 853, 855, 856,
        870, 878,
        880, 881, 882, 883, 886, 888,
        90, 91, 92, 93, 94, 95, 98,
        960, 961, 962, 963, 964, 965, 966, 967, 968,
        // WHY: ITU's list gives 970 as "Reserved", note l: "Reserved for the Palestinian
        // Authority" (Annex to ITU Operational Bulletin No. 1114). Palestinian operators use it
        // and +970 numbers are dialled internationally, so refusing it would refuse real numbers.
        // Accepted by maintainer decision in rule-codes/itu-t-e-164#1.
        970,
        971, 972, 973, 974, 975, 976, 977, 979,
        991, 992, 993, 994, 995, 996, 998,
    ]
}
