public enum LargestRectangle {
    public static func maxArea(_ heights: [Int]) -> Int {
        let n = heights.count
        if n == 0 { return 0 }
        var stack = [Int]()
        var best = 0
        for i in 0...n {
            let h = i == n ? 0 : heights[i]
            while let top = stack.last, heights[top] > h {
                stack.removeLast()
                let height = heights[top]
                let left = stack.last ?? -1
                best = max(best, height * (i - left - 1))
            }
            if i < n { stack.append(i) }
        }
        return best
    }
}
