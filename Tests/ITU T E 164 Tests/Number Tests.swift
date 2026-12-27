import ITU_T_E_164
import Testing

@Suite struct `Number Tests` {
    @Test func `separators are dropped and the plain international form is rendered`() throws {
        #expect(try ITU.T.E.`164`.Number("+31 20 123 4567").description == "+31201234567")
        #expect(try ITU.T.E.`164`.Number("+31.20.123.45.67").description == "+31201234567")
        #expect(try ITU.T.E.`164`.Number("+31-20-1234567").description == "+31201234567")
        #expect(try ITU.T.E.`164`.Number("+1 (415) 555-2671").description == "+14155552671")
        #expect(try ITU.T.E.`164`.Number("  +44 20 7946 0018  ").description == "+442079460018")
    }

    @Test func `a (0) trunk prefix after the country code is left out`() throws {
        #expect(try ITU.T.E.`164`.Number("+31 (0)20 123 4567").description == "+31201234567")
        #expect(try ITU.T.E.`164`.Number("+44 (0) 20 7946 0018").description == "+442079460018")
    }

    @Test func `the plus sign is optional, because country codes are prefix-free`() throws {
        #expect(try ITU.T.E.`164`.Number("31 20 123 4567") == ITU.T.E.`164`.Number("+31201234567"))
    }

    @Test func `one-digit country codes`() throws {
        let american = try ITU.T.E.`164`.Number("+1 212 555 0123")
        #expect(american.country.value == 1)
        #expect(american.nationalSignificantNumber == "2125550123")
        let russian = try ITU.T.E.`164`.Number("+7 495 123-45-67")
        #expect(russian.country.value == 7)
        #expect(russian.nationalSignificantNumber == "4951234567")
    }

    @Test func `two-digit country codes`() throws {
        let dutch = try ITU.T.E.`164`.Number("+31 20 123 4567")
        #expect(dutch.country.value == 31)
        #expect(dutch.country.digits == 2)
        #expect(dutch.nationalSignificantNumber == "201234567")
        #expect(try ITU.T.E.`164`.Number("+49 30 1234567").country.value == 49)
    }

    @Test func `three-digit country codes`() throws {
        let irish = try ITU.T.E.`164`.Number("+353 1 234 5678")
        #expect(irish.country.value == 353)
        #expect(irish.country.digits == 3)
        #expect(irish.nationalSignificantNumber == "12345678")
        #expect(try ITU.T.E.`164`.Number("+880 2 1234 5678").country.value == 880)
        #expect(try ITU.T.E.`164`.Number("+800 1234 5678").country.value == 800)
    }

    @Test func `970 is accepted although ITU lists it as reserved`() throws {
        let palestinian = try ITU.T.E.`164`.Number("+970 2 123 4567")
        #expect(palestinian.country.value == 970)
        #expect(palestinian.nationalSignificantNumber == "21234567")
        #expect(palestinian.description == "+97021234567")
        #expect(ITU.T.E.`164`.Country.Code(970)?.digits == 3)
        #expect(ITU.T.E.`164`.Country.Code(379) == nil)
    }

    @Test func `15 digits are accepted and more are refused`() throws {
        let longest = try ITU.T.E.`164`.Number("+31 2012 3456 7890 1")
        #expect(longest.digits == 15)
        #expect(throws: ITU.T.E.`164`.Number.Error.length(16)) {
            try ITU.T.E.`164`.Number("+31 2012 3456 7890 12")
        }
        #expect(throws: ITU.T.E.`164`.Number.Error.length(16)) {
            try ITU.T.E.`164`.Number(
                country: ITU.T.E.`164`.Country.Code(353)!,
                nationalSignificantNumber: "1234567890123"
            )
        }
    }

    @Test func `letters are refused`() {
        #expect(throws: ITU.T.E.`164`.Number.Error.character("F")) {
            try ITU.T.E.`164`.Number("+1 800 FLOWERS")
        }
        #expect(throws: ITU.T.E.`164`.Number.Error.character("x")) {
            try ITU.T.E.`164`.Number("+31 20 123 4567 x12")
        }
        #expect(throws: ITU.T.E.`164`.Number.Error.character("a")) {
            try ITU.T.E.`164`.Number(country: ITU.T.E.`164`.Country.Code(31)!, nationalSignificantNumber: "20a")
        }
    }

    @Test func `a character outside ASCII is refused whole`() {
        #expect(throws: ITU.T.E.`164`.Number.Error.character("\u{FF13}")) {
            try ITU.T.E.`164`.Number("+\u{FF13}1 20 123 4567")
        }
        #expect(throws: ITU.T.E.`164`.Number.Error.character("\u{1F4DE}")) {
            try ITU.T.E.`164`.Number("+31 20 123 4567 \u{1F4DE}")
        }
        #expect(throws: ITU.T.E.`164`.Number.Error.character("\u{E9}")) {
            try ITU.T.E.`164`.Number(country: ITU.T.E.`164`.Country.Code(31)!, nationalSignificantNumber: "20\u{E9}")
        }
    }

    @Test func `other malformed text is refused`() {
        #expect(throws: ITU.T.E.`164`.Number.Error.empty) { try ITU.T.E.`164`.Number("") }
        #expect(throws: ITU.T.E.`164`.Number.Error.empty) { try ITU.T.E.`164`.Number("+ ( ) -") }
        #expect(throws: ITU.T.E.`164`.Number.Error.plusSign) { try ITU.T.E.`164`.Number("++31201234567") }
        #expect(throws: ITU.T.E.`164`.Number.Error.plusSign) { try ITU.T.E.`164`.Number("31+201234567") }
        #expect(throws: ITU.T.E.`164`.Number.Error.character("/")) { try ITU.T.E.`164`.Number("+31 20/1234567") }
        #expect(throws: ITU.T.E.`164`.Number.Error.countryCode) { try ITU.T.E.`164`.Number("020 123 4567") }
        #expect(throws: ITU.T.E.`164`.Number.Error.countryCode) { try ITU.T.E.`164`.Number("0031 20 123 4567") }
        #expect(throws: ITU.T.E.`164`.Number.Error.countryCode) { try ITU.T.E.`164`.Number("+28 123 4567") }
        #expect(throws: ITU.T.E.`164`.Number.Error.nationalSignificantNumber) { try ITU.T.E.`164`.Number("+31") }
    }

    @Test func `the rendered form reads back to the same number`() throws {
        for text in ["+1 212 555 0123", "+31 (0)20 123 4567", "+353 1 234 5678"] {
            let number = try ITU.T.E.`164`.Number(text)
            #expect(try ITU.T.E.`164`.Number(number.description) == number)
        }
    }

    @Test func `a number is made from its country code and national significant number`() throws {
        let dutch = try #require(ITU.T.E.`164`.Country.Code(31))
        let number = try ITU.T.E.`164`.Number(country: dutch, nationalSignificantNumber: "201234567")
        #expect(number.description == "+31201234567")
        #expect(try number == ITU.T.E.`164`.Number("+31 20 123 4567"))
        #expect(throws: ITU.T.E.`164`.Number.Error.nationalSignificantNumber) {
            try ITU.T.E.`164`.Number(country: dutch, nationalSignificantNumber: "")
        }
    }

    @Test func `the first three digits decide the country code, from 000 to 999`() throws {
        for first in 0...9 {
            for second in 0...9 {
                for third in 0...9 {
                    let prefixes = [first, first * 10 + second, first * 100 + second * 10 + third]
                    let expected = first == 0 ? nil : prefixes.lazy.compactMap { ITU.T.E.`164`.Country.Code(UInt16($0)) }.first
                    let text = "+\(first)\(second)\(third)5550123"
                    if let expected {
                        #expect(try ITU.T.E.`164`.Number(text).country == expected)
                    } else {
                        #expect(throws: ITU.T.E.`164`.Number.Error.countryCode) { try ITU.T.E.`164`.Number(text) }
                    }
                }
            }
        }
    }

    @Test func `only a whole (0) after a digit is a trunk prefix`() throws {
        #expect(try ITU.T.E.`164`.Number("+31 (0").description == "+310")
        #expect(try ITU.T.E.`164`.Number("+31 (01) 5").description == "+31015")
        #expect(try ITU.T.E.`164`.Number("+1 (4)").description == "+14")
        #expect(throws: ITU.T.E.`164`.Number.Error.countryCode) { try ITU.T.E.`164`.Number("(0) 31 20 123 4567") }
        #expect(throws: ITU.T.E.`164`.Number.Error.nationalSignificantNumber) { try ITU.T.E.`164`.Number("+31 (") }
    }
}
