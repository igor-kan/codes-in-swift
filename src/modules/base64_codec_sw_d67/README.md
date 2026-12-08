# RFC 4648 Base64 Encoder and Decoder (`base64_codec_sw_d67`)

> Category: **Encoding** | Language: **Swift 5.10+**

## Overview

Encodes arbitrary UTF-8 text into RFC 4648 Base64 with standard padding and decodes the alphabet stream back by accumulating six-bit groups into output bytes.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) three-byte grouping encode and six-bit accumulator decode over N bytes` |
| **Space Complexity** | `O(N) output buffer plus constant accumulator state` |

## Mathematical & Safety Invariants

- Encoding then decoding returns the original text and the canonical padded output matches the standard vectors.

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
