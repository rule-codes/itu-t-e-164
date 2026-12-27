import ITU_T_E_164
import Testing

@Suite struct `Country.Code Tests` {
    @Test func `only assigned country codes exist`() {
        #expect(ITU.T.E.`164`.Country.Code(1)?.digits == 1)
        #expect(ITU.T.E.`164`.Country.Code(31)?.digits == 2)
        #expect(ITU.T.E.`164`.Country.Code(353)?.digits == 3)
        #expect(ITU.T.E.`164`.Country.Code(388) != nil)
        #expect(ITU.T.E.`164`.Country.Code(991) != nil)
        #expect(ITU.T.E.`164`.Country.Code(0) == nil)
        #expect(ITU.T.E.`164`.Country.Code(28) == nil)
        #expect(ITU.T.E.`164`.Country.Code(259) == nil)
        #expect(ITU.T.E.`164`.Country.Code(3) == nil)
        #expect(ITU.T.E.`164`.Country.Code(379) == nil)
        #expect(ITU.T.E.`164`.Country.Code(999) == nil)
        #expect(ITU.T.E.`164`.Country.Code(1000) == nil)
    }

    @Test func `assigned country codes are prefix-free`() {
        let codes = ITU.T.E.`164`.Country.Code.assigned.map(\.description)
        #expect(codes.count == Set(codes).count)
        for code in codes {
            for other in codes where other != code {
                #expect(!other.hasPrefix(code), "\(code) is a prefix of \(other)")
            }
        }
    }

    @Test func `assigned is ascending`() {
        let assigned = ITU.T.E.`164`.Country.Code.assigned
        #expect(assigned == assigned.sorted())
        #expect(assigned.first?.value == 1)
    }

    @Test func `country codes are ordered by their value`() throws {
        let american = try #require(ITU.T.E.`164`.Country.Code(1))
        let dutch = try #require(ITU.T.E.`164`.Country.Code(31))
        #expect(american < dutch)
        #expect(!(dutch < american))
        #expect(!(dutch < dutch))
    }
}
