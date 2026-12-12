#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Wavenumber

    extension Allocations {
        static let wavenumber: Wavenumber.Value<Double> = Wavenumber.amount(3.0)
        static let angular: Frequency.Angular.Value<Double> = Frequency.Angular.amount(6.0)
        static let velocity: Velocity.Value<Double> = Velocity.amount(2.0)

        @Test
        func `a wavenumber times a velocity is an angular frequency`() {
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(Self.wavenumber * Self.velocity)
            }
        }

        @Test
        func `an angular frequency over a velocity is a wavenumber`() {
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) {
                Benchmark.consume(Self.angular / Self.velocity)
            }
        }
    }
#endif
