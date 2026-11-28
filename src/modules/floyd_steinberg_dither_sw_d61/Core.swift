public enum FloydSteinberg {
    public static func dither(_ pixels: [Double], width: Int, height: Int) -> [Double] {
        guard width > 0, height > 0, pixels.count == width * height else {
            return []
        }
        var buffer = pixels
        for y in 0..<height {
            for x in 0..<width {
                let index = y * width + x
                let old = min(max(buffer[index], 0.0), 1.0)
                let quantized = old < 0.5 ? 0.0 : 1.0
                let error = old - quantized
                buffer[index] = quantized
                if x + 1 < width {
                    buffer[index + 1] += error * 7.0 / 16.0
                }
                if y + 1 < height {
                    if x > 0 {
                        buffer[index + width - 1] += error * 3.0 / 16.0
                    }
                    buffer[index + width] += error * 5.0 / 16.0
                    if x + 1 < width {
                        buffer[index + width + 1] += error / 16.0
                    }
                }
            }
        }
        return buffer
    }
}
