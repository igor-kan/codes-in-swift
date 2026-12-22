public enum CocktailShakerSort {
    public static func sort(_ input: [Int]) -> [Int] {
        var a = input
        let n = a.count
        if n <= 1 { return a }
        var lo = 0
        var hi = n - 1
        while lo < hi {
            var swapped = false
            for i in lo..<hi {
                if a[i] > a[i + 1] {
                    a.swapAt(i, i + 1)
                    swapped = true
                }
            }
            if !swapped { break }
            hi -= 1
            swapped = false
            if lo < hi {
                for i in stride(from: hi, to: lo, by: -1) {
                    if a[i] < a[i - 1] {
                        a.swapAt(i, i - 1)
                        swapped = true
                    }
                }
                if !swapped { break }
                lo += 1
            }
        }
        return a
    }
}
