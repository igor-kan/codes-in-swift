public enum CaesarCipher {
    public static func shift(_ text: String, by amount: Int) -> String {
        let normalized = ((amount % 26) + 26) % 26
        let bytes = Array(text.utf8)
        var out = [UInt8]()
        out.reserveCapacity(bytes.count)
        for b in bytes {
            if b >= 65 && b <= 90 {
                let offset = UInt8((Int(b - 65) + normalized) % 26)
                out.append(65 + offset)
            } else if b >= 97 && b <= 122 {
                let offset = UInt8((Int(b - 97) + normalized) % 26)
                out.append(97 + offset)
            } else {
                out.append(b)
            }
        }
        return String(decoding: out, as: UTF8.self)
    }

    public static func encode(_ text: String, shift amount: Int) -> String {
        return shift(text, by: amount)
    }

    public static func decode(_ text: String, shift amount: Int) -> String {
        return shift(text, by: 26 - (((amount % 26) + 26) % 26))
    }
}
