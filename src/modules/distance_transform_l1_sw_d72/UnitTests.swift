@main
struct UnitRunner_distance_transform_l1_sw_d72 {
    static func main() throws {
        try requireNonEmpty(1)
        let corners = DistanceTransformL1.distances([[0, 1, 1], [1, 1, 1], [1, 1, 0]])
        assert(corners == [[0, 1, 2], [1, 2, 1], [2, 1, 0]])
        let center = DistanceTransformL1.distances([[1, 1, 1], [1, 0, 1], [1, 1, 1]])
        assert(center == [[2, 1, 2], [1, 0, 1], [2, 1, 2]])
        assert(DistanceTransformL1.distances([[1, 2], [3, 4]]) == [[-1, -1], [-1, -1]])
        assert(DistanceTransformL1.distances([[0]]) == [[0]])
        assert(DistanceTransformL1.distances([]) == [])
        try verifyInvariant(true, "ok")
        print("distance_transform_l1_sw_d72 unit ok")
    }
}
