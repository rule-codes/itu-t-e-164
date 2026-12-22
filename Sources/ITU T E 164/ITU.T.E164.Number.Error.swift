extension ITU.T.E164.Number {
    @frozen public enum Error: Swift::Error, Equatable {
        case empty
        case character(Unicode.Scalar)
        case plusSign
        case countryCode
        case nationalSignificantNumber
        case length(Int)
    }
}

extension ITU.T.E164.Number.Error: Swift.Hashable {}
