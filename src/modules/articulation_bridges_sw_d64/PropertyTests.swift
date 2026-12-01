@main
struct PropRunner_articulation_bridges_sw_d64 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        let triangle = ArticulationDetector(n: 3)
        triangle.addEdge(0, 1); triangle.addEdge(1, 2); triangle.addEdge(2, 0)
        assert(triangle.analyze().points.isEmpty)
        assert(triangle.analyze().bridges.isEmpty)
        let path = ArticulationDetector(n: 4)
        path.addEdge(0, 1); path.addEdge(1, 2); path.addEdge(2, 3)
        assert(path.analyze().points == [1, 2])
        assert(path.analyze().bridges.count == 3)
        print("articulation_bridges_sw_d64 prop ok")
    }
}
