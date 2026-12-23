import ITU_T_E_164
import Testing

@Suite struct `ITU.T.E164 Tests` {
    @Test func `the old path names the same type as the number under its series`() {
        #expect(ITU.T.E164.self == ITU.T.E.`164`.self)
    }
}
