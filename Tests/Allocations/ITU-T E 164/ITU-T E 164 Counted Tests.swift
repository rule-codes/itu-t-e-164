#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ITU_T_E_164
    import Testing

    extension Allocations {
        @Test
        func `Country code and number`() throws {
            let code = try #require(ITU.T.E.`164`.Country.Code(31))
            let other = try #require(ITU.T.E.`164`.Country.Code(1))
            let number = try ITU.T.E.`164`.Number("+31 20 123 4567")
            Self.record("ITU.T.E.`164`.Country.Code.<(_:_:)", expected: 0) { Benchmark.consume(other < code) }
            Self.record("ITU.T.E.`164`.Country.Code.description", expected: 0) { Benchmark.consume(code.description) }
            Self.record("ITU.T.E.`164`.Country.Code.digits", expected: 0) { Benchmark.consume(code.digits) }
            Self.record("ITU.T.E.`164`.Number.description", expected: 0) { Benchmark.consume(number.description) }
            Self.record("ITU.T.E.`164`.Number.digits", expected: 0) { Benchmark.consume(number.digits) }
            Self.record("ITU.T.E.`164`.Number.init(_:)", expected: 1) {
                do throws(ITU.T.E.`164`.Number.Error) {
                    Benchmark.consume(try ITU.T.E.`164`.Number("+31 20 123 4567"))
                } catch {}
            }
            Self.record("ITU.T.E.`164`.Number.init(country:nationalSignificantNumber:)", expected: 1) {
                do throws(ITU.T.E.`164`.Number.Error) {
                    Benchmark.consume(try ITU.T.E.`164`.Number(country: code, nationalSignificantNumber: "201234567"))
                } catch {}
            }
        }
    }
#endif
