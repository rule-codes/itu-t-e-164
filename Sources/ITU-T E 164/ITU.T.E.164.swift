public import ITU_T

/// ITU-T E.164: the international public telecommunication numbering plan.
///
/// An international number is a country code followed by a national significant number,
/// at most 15 digits in all. Country codes are prefix-free, so the digits alone say where the
/// country code ends.
extension ITU.T.E {
    public enum `164` {}
}

extension ITU.T.E.`164` {
    /// The most digits an international number has, country code included (E.164 clause 6.1).
    public static let maximumDigits = 15
}
