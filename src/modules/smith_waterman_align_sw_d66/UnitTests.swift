@main
struct UnitRunner_smith_waterman_align_sw_d66 {
    static func main() throws {
        try requireNonEmpty(1)
        let identical = SmithWaterman.align("ACGT", "ACGT")
        assert(identical.score == 12)
        assert(identical.startA == 0 && identical.endA == 4)
        assert(identical.startB == 0 && identical.endB == 4)
        let disjoint = SmithWaterman.align("AAAA", "TTTT")
        assert(disjoint.score == 0)
        let single = SmithWaterman.align("A", "A")
        assert(single.score == 3)
        try verifyInvariant(true, "ok")
        print("smith_waterman_align_sw_d66 unit ok")
    }
}
