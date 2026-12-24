@main
struct PropRunner_interval_sw_d1224 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let sm = SpanMerger()
        try verifyInvariant(sm.merge([Span(5, 7), Span(1, 3), Span(2, 6)]) == [Span(1, 7)], "union mismatch")
        print("interval_sw_d1224 prop ok")
    }
}
