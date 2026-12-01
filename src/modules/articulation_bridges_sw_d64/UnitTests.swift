@main
struct UnitRunner_articulation_bridges_sw_d64 {
    static func main() throws {
        try requireNonEmpty(1)
        let detector = ArticulationDetector(n: 5)
        detector.addEdge(0, 1); detector.addEdge(1, 2); detector.addEdge(2, 0)
        detector.addEdge(1, 3); detector.addEdge(3, 4)
        let info = detector.analyze()
        assert(info.points == [1, 3])
        assert(info.bridges.count == 2)
        assert(info.bridges.contains { $0.0 == 3 && $0.1 == 4 })
        try verifyInvariant(true, "ok")
        print("articulation_bridges_sw_d64 unit ok")
    }
}
