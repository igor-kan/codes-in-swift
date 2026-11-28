public enum PerlinNoise {
    private static let permutation: [Int] = {
        var p = Array(0..<256)
        var state: UInt64 = 0x2545F4914F6CDD1D
        for i in stride(from: 255, through: 1, by: -1) {
            state = state &* 6364136223846793005 &+ 1442695040888963407
            let j = Int(state % UInt64(i + 1))
            p.swapAt(i, j)
        }
        return p + p
    }()

    private static func fade(_ t: Double) -> Double {
        return t * t * t * (t * (t * 6.0 - 15.0) + 10.0)
    }

    private static func lerp(_ a: Double, _ b: Double, _ t: Double) -> Double {
        return a + t * (b - a)
    }

    private static func grad2(_ hash: Int, _ x: Double, _ y: Double) -> Double {
        switch hash & 7 {
        case 0: return x + y
        case 1: return -x + y
        case 2: return x - y
        case 3: return -x - y
        case 4: return x
        case 5: return -x
        case 6: return y
        default: return -y
        }
    }

    public static func noise2D(_ x: Double, _ y: Double) -> Double {
        let floorX = x.rounded(.down)
        let floorY = y.rounded(.down)
        let xi = Int(floorX) & 255
        let yi = Int(floorY) & 255
        let xf = x - floorX
        let yf = y - floorY
        let u = fade(xf)
        let v = fade(yf)
        let aa = permutation[xi] + yi
        let ab = permutation[xi] + yi + 1
        let ba = permutation[xi + 1] + yi
        let bb = permutation[xi + 1] + yi + 1
        let x1 = lerp(grad2(permutation[aa], xf, yf), grad2(permutation[ba], xf - 1.0, yf), u)
        let x2 = lerp(grad2(permutation[ab], xf, yf - 1.0), grad2(permutation[bb], xf - 1.0, yf - 1.0), u)
        return lerp(x1, x2, v)
    }
}
