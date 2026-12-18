public enum BitonicSort {
    public static func sort(_ input: [Int]) -> [Int] {
        let n = input.count
        if n <= 1 { return input }
        var power = 1
        while power < n { power <<= 1 }
        var a = input
        if power > n {
            a.append(contentsOf: [Int](repeating: Int.max, count: power - n))
        }
        bitonic(&a, low: 0, count: power, dir: true)
        return Array(a.prefix(n))
    }

    private static func compareSwap(_ a: inout [Int], _ i: Int, _ j: Int, _ ascending: Bool) {
        if (a[i] > a[j]) == ascending {
            a.swapAt(i, j)
        }
    }

    private static func merge(_ a: inout [Int], low: Int, count: Int, dir: Bool) {
        if count > 1 {
            let half = count / 2
            for i in low..<(low + half) {
                compareSwap(&a, i, i + half, dir)
            }
            merge(&a, low: low, count: half, dir: dir)
            merge(&a, low: low + half, count: half, dir: dir)
        }
    }

    private static func bitonic(_ a: inout [Int], low: Int, count: Int, dir: Bool) {
        if count > 1 {
            let half = count / 2
            bitonic(&a, low: low, count: half, dir: true)
            bitonic(&a, low: low + half, count: half, dir: false)
            merge(&a, low: low, count: count, dir: dir)
        }
    }
}
