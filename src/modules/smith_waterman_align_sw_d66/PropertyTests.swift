@main
struct PropRunner_smith_waterman_align_sw_d66 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let a = "GATTACA"
        let b = "GCATGCU"
        let forward = SmithWaterman.align(a, b)
        let backward = SmithWaterman.align(b, a)
        assert(forward.score == backward.score)
        assert(forward.score >= 0)
        assert(forward.score <= min(a.count, b.count) * 3)
        assert(forward.startA >= 0 && forward.startA <= forward.endA)
        assert(forward.endA <= a.count)
        assert(forward.startB >= 0 && forward.startB <= forward.endB)
        assert(forward.endB <= b.count)
        let empty = SmithWaterman.align("", "ACGT")
        assert(empty.score == 0)
        print("smith_waterman_align_sw_d66 prop ok")
    }
}
