@main
struct UnitRunner_needleman_wunsch_align_sw_d61 {
    static func main() throws {
        try requireNonEmpty(1)
        let same = NeedlemanWunsch.align("GATTACA", "GATTACA")
        assert(same.score == 14 && same.alignedA == "GATTACA" && same.alignedB == "GATTACA")
        let emptyLeft = NeedlemanWunsch.align("", "ABC")
        assert(emptyLeft.score == -6 && emptyLeft.alignedA == "---" && emptyLeft.alignedB == "ABC")
        try verifyInvariant(true, "ok")
        print("needleman_wunsch_align_sw_d61 unit ok")
    }
}
