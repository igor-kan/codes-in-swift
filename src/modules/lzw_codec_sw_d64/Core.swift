public enum LzwCodec {
    public static func compress(_ text: String) -> [Int] {
        var dictionary: [String: Int] = [:]
        for i in 0..<256 {
            dictionary[String(UnicodeScalar(i)!)] = i
        }
        var nextCode = 256
        var current = ""
        var output: [Int] = []
        for ch in text {
            let candidate = current + String(ch)
            if dictionary[candidate] != nil {
                current = candidate
            } else {
                output.append(dictionary[current]!)
                dictionary[candidate] = nextCode
                nextCode += 1
                current = String(ch)
            }
        }
        if !current.isEmpty {
            output.append(dictionary[current]!)
        }
        return output
    }

    public static func expand(_ codes: [Int]) -> String {
        guard !codes.isEmpty else { return "" }
        var dictionary: [Int: String] = [:]
        for i in 0..<256 {
            dictionary[i] = String(UnicodeScalar(i)!)
        }
        var nextCode = 256
        guard let first = dictionary[codes[0]] else { return "" }
        var previous = first
        var output = first
        for idx in 1..<codes.count {
            let code = codes[idx]
            let entry: String
            if let known = dictionary[code] {
                entry = known
            } else if code == nextCode {
                entry = previous + String(previous.first!)
            } else {
                return ""
            }
            output += entry
            dictionary[nextCode] = previous + String(entry.first!)
            nextCode += 1
            previous = entry
        }
        return output
    }
}
