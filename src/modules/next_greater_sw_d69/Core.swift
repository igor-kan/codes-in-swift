public enum NextGreater {
    public static func toRight(_ values: [Int]) -> [Int] {
        var result = [Int](repeating: -1, count: values.count)
        var stack = [Int]()
        for i in 0..<values.count {
            while let top = stack.last, values[top] < values[i] {
                result[top] = values[i]
                stack.removeLast()
            }
            stack.append(i)
        }
        return result
    }
}
