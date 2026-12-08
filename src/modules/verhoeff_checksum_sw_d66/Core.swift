public enum Verhoeff {
    private static let multiplication: [[Int]] = [
        [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
        [1, 2, 3, 4, 0, 6, 7, 8, 9, 5],
        [2, 3, 4, 0, 1, 7, 8, 9, 5, 6],
        [3, 4, 0, 1, 2, 8, 9, 5, 6, 7],
        [4, 0, 1, 2, 3, 9, 5, 6, 7, 8],
        [5, 9, 8, 7, 6, 0, 4, 3, 2, 1],
        [6, 5, 9, 8, 7, 1, 0, 4, 3, 2],
        [7, 6, 5, 9, 8, 2, 1, 0, 4, 3],
        [8, 7, 6, 5, 9, 3, 2, 1, 0, 4],
        [9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
    ]

    private static let permutation: [[Int]] = [
        [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
        [1, 5, 7, 6, 2, 8, 3, 0, 9, 4],
        [5, 8, 0, 3, 7, 9, 6, 1, 4, 2],
        [8, 9, 1, 6, 0, 4, 3, 5, 2, 7],
        [9, 4, 5, 3, 1, 2, 6, 8, 7, 0],
        [4, 2, 8, 6, 5, 7, 3, 9, 0, 1],
        [2, 7, 9, 3, 8, 0, 6, 4, 1, 5],
        [7, 0, 4, 6, 9, 1, 3, 2, 5, 8]
    ]

    private static let inverse: [Int] = [0, 4, 3, 2, 1, 5, 6, 7, 8, 9]

    private static func digits(_ text: String) -> [Int]? {
        let mapped = text.compactMap { $0.wholeNumberValue }
        return mapped.count == text.count ? mapped : nil
    }

    public static func checkDigit(_ payload: String) -> Int {
        guard let values = digits(payload) else { return -1 }
        var state = 0
        for (offset, value) in values.reversed().enumerated() {
            state = multiplication[state][permutation[(offset + 1) % 8][value]]
        }
        return inverse[state]
    }

    public static func appendCheckDigit(_ payload: String) -> String {
        let digit = checkDigit(payload)
        return digit < 0 ? payload : payload + String(digit)
    }

    public static func isValid(_ number: String) -> Bool {
        guard let values = digits(number), !values.isEmpty else { return false }
        var state = 0
        for (offset, value) in values.reversed().enumerated() {
            state = multiplication[state][permutation[offset % 8][value]]
        }
        return state == 0
    }
}
