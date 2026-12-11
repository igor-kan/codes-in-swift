@main
struct PropRunner_next_greater_sw_d69 {
    static func main() throws {
        try assertNonNegative(0, "zero")
        func brute(_ values: [Int]) -> [Int] {
            var out = [Int](repeating: -1, count: values.count)
            for i in 0..<values.count {
                var j = i + 1
                while j < values.count {
                    if values[j] > values[i] { out[i] = values[j]; break }
                    j += 1
                }
            }
            return out
        }
        let cases: [[Int]] = [[4, 2, 7, 1, 6], [1, 2, 3, 4, 5], [5, 4, 3, 2, 1], [3, 3, 4, 2]]
        for values in cases {
            assert(NextGreater.toRight(values) == brute(values))
        }
        assert(NextGreater.toRight([7]) == [-1])
        print("next_greater_sw_d69 prop ok")
    }
}
