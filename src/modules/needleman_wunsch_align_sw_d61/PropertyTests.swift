@main
struct PropRunner_needleman_wunsch_align_sw_d61 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let fwd = NeedlemanWunsch.align("AGCT", "ACGTT")
        let rev = NeedlemanWunsch.align("ACGTT", "AGCT")
        assert(fwd.score == rev.score)
        assert(fwd.alignedA.count == fwd.alignedB.count)
        let charsA = Array(fwd.alignedA)
        let charsB = Array(fwd.alignedB)
        var recomputed = 0
        for k in charsA.indices {
            if charsA[k] == "-" || charsB[k] == "-" {
                recomputed -= 2
            } else if charsA[k] == charsB[k] {
                recomputed += 2
            } else {
                recomputed -= 1
            }
        }
        assert(recomputed == fwd.score)
        print("needleman_wunsch_align_sw_d61 prop ok")
    }
}
