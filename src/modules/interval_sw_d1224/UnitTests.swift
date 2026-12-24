@main
struct UnitRunner_interval_sw_d1224 {
    static func main() throws {
        try requireNonEmpty(1)
        let sm = SpanMerger()
        try verifyInvariant(sm.merge([Span(1, 3), Span(2, 6), Span(8, 10)]) == [Span(1, 6), Span(8, 10)], "merge mismatch")
        try verifyInvariant(true, "ok")
        print("interval_sw_d1224 unit ok")
    }
}
