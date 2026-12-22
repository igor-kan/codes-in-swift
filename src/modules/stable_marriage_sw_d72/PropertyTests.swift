@main
struct PropRunner_stable_marriage_sw_d72 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let men = [[0, 1, 2, 3], [1, 0, 3, 2], [2, 3, 0, 1], [3, 2, 1, 0]]
        let women = [[1, 0, 3, 2], [0, 2, 1, 3], [3, 1, 0, 2], [2, 3, 0, 1]]
        let match = StableMarriage.match(menPrefs: men, womenPrefs: women)
        assert(match.count == 4)
        assert(Set(match).count == 4)
        var womanPartner = [Int](repeating: -1, count: 4)
        for (m, w) in match.enumerated() { womanPartner[w] = m }
        for m in 0..<4 {
            for w in 0..<4 where w != match[m] {
                let mPrefersW = men[m].firstIndex(of: w)! < men[m].firstIndex(of: match[m])!
                let wPrefersM = (women[w].firstIndex(of: m) ?? 99) < (women[w].firstIndex(of: womanPartner[w]) ?? 99)
                assert(!(mPrefersW && wPrefersM))
            }
        }
        print("stable_marriage_sw_d72 prop ok")
    }
}
