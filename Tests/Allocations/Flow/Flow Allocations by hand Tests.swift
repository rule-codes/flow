#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Flow
    import Testing

    extension Allocations {
        @Test
        func `A volume flow times a duration is a volume`() {
            let flow = Flow.Volume.amount(3.0)
            let duration = Time.Duration.seconds(2.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(flow * duration) }
        }

        @Test
        func `A volume over a duration is a volume flow`() {
            let volume = Space::Space.Volume<Space.Physical>.amount(6.0)
            let duration = Time.Duration.seconds(2.0)
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(volume / duration) }
        }
    }
#endif
