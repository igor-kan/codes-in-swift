public enum Soundex {
    private static func digitCode(_ ch: Character) -> Int {
        switch ch {
        case "B", "F", "P", "V": return 1
        case "C", "G", "J", "K", "Q", "S", "X", "Z": return 2
        case "D", "T": return 3
        case "L": return 4
        case "M", "N": return 5
        case "R": return 6
        default: return 0
        }
    }

    public static func encode(_ name: String) -> String {
        let letters = name.uppercased().filter { $0 >= "A" && $0 <= "Z" }
        guard let first = letters.first else { return "0000" }
        var result = String(first)
        var lastCode = digitCode(first)
        for ch in letters.dropFirst() {
            let code = digitCode(ch)
            if code != 0 && code != lastCode {
                result.append(String(code))
            }
            if ch != "H" && ch != "W" {
                lastCode = code
            }
        }
        while result.count < 4 {
            result.append("0")
        }
        return String(result.prefix(4))
    }
}
