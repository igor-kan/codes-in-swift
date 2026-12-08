public enum Base64Codec {
    private static let alphabet: [UInt8] = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".utf8)
    private static let pad: UInt8 = 61

    public static func encode(_ text: String) -> String {
        let bytes = Array(text.utf8)
        var out = [UInt8]()
        var i = 0
        while i < bytes.count {
            let b0 = Int(bytes[i])
            let b1 = i + 1 < bytes.count ? Int(bytes[i + 1]) : 0
            let b2 = i + 2 < bytes.count ? Int(bytes[i + 2]) : 0
            let triple = (b0 << 16) | (b1 << 8) | b2
            out.append(alphabet[(triple >> 18) & 0x3f])
            out.append(alphabet[(triple >> 12) & 0x3f])
            out.append(i + 1 < bytes.count ? alphabet[(triple >> 6) & 0x3f] : pad)
            out.append(i + 2 < bytes.count ? alphabet[triple & 0x3f] : pad)
            i += 3
        }
        return String(decoding: out, as: UTF8.self)
    }

    private static func value(_ byte: UInt8) -> Int {
        switch byte {
        case 65...90: return Int(byte - 65)
        case 97...122: return Int(byte - 97) + 26
        case 48...57: return Int(byte - 48) + 52
        case 43: return 62
        case 47: return 63
        default: return -1
        }
    }

    public static func decode(_ text: String) -> String? {
        let bytes = Array(text.utf8)
        var out = [UInt8]()
        var buffer = 0
        var bits = 0
        for byte in bytes {
            if byte == 61 { break }
            let v = value(byte)
            guard v >= 0 else { return nil }
            buffer = (buffer << 6) | v
            bits += 6
            if bits >= 8 {
                bits -= 8
                out.append(UInt8((buffer >> bits) & 0xff))
            }
        }
        return String(decoding: out, as: UTF8.self)
    }
}
