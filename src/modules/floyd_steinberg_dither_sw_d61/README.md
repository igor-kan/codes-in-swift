# Floyd-Steinberg Error-Diffusion Dithering (`floyd_steinberg_dither_sw_d61`)

> Category: **Image Processing** | Language: **Swift 5.10+**

## Overview

Converts a grayscale buffer to binary levels with Floyd-Steinberg dithering, distributing each quantization error to right, lower-left, lower, and lower-right neighbors.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * M) single-pass scan with seven-sixteenths error diffusion` |
| **Space Complexity** | `O(N * M) working buffer` |

## Mathematical & Safety Invariants

- Every output sample is binary and constant mid-gray input preserves its mean within a small band.

## Module Architecture

| File | Lifecycle Role |
| :--- | :--- |
| `Types.swift` | Stage 01 |
| `Errors.swift` | Stage 02 |
| `Contract.swift` | Stage 03 |
| `Core.swift` | Stage 04 |
| `Validation.swift` | Stage 05 |
| `FastPath.swift` | Stage 06 |
| `Concurrent.swift` | Stage 07 |
| `Invariants.swift` | Stage 08 |
| `UnitTests.swift` | Stage 09 |
| `PropertyTests.swift` | Stage 10 |
| `Benchmark.swift` | Stage 11 |
| `README.md` | Stage 12 |

## Verification & Execution Example

```text
swiftc *.swift -o test_swift && ./test_swift
```

---
© 2026 Igor Kan
