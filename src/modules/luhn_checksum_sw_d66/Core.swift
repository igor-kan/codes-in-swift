public enum Luhn {
    private static func digits(_ text: String) -> [Int]? {
        let mapped = text.compactMap { $0.wholeNumberValue }
        return mapped.count == text.count ? mapped : nil
    }

    private static func weightedSum(_ values: [Int], doubleFromRight: Bool) -> Int {
        var total = 0
        for (offset, value) in values.reversed().enumerated() {
            let shouldDouble = doubleFromRight ? offset % 2 == 1 : offset % 2 == 0
            if shouldDouble {
                let doubled = value * 2
                total += doubled > 9 ? doubled - 9 : doubled
            } else {
                total += value
            }
        }
        return total
    }

    public static func isValid(_ number: String) -> Bool {
        guard let values = digits(number), !values.isEmpty else { return false }
        return weightedSum(values, doubleFromRight: true) % 10 == 0
    }

    public static func checkDigit(_ payload: String) -> Int {
        guard let values = digits(payload) else { return -1 }
        let total = weightedSum(values, doubleFromRight: false)
        return (10 - total % 10) % 10
    }

    public static func appendCheckDigit(_ payload: String) -> String {
        let digit = checkDigit(payload)
        return digit < 0 ? payload : payload + String(digit)
    }
}
