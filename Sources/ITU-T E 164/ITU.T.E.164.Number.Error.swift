extension ITU.T.E.`164`.Number {
    public enum Error: Swift::Error, Sendable, Equatable {
        /// The text holds no digits.
        case empty
        /// A character that is not a digit, a leading `+` or a separator, such as a letter.
        case character(Unicode.Scalar)
        /// A `+` after a digit or after another `+`.
        case plusSign
        /// The digits do not start with an assigned country code.
        case countryCode
        /// A country code with no digits after it.
        case nationalSignificantNumber
        /// More than 15 digits; the associated value is how many.
        case length(Int)
    }
}
