# LZW Dictionary Compression and Expansion Codec (`lzw_codec_sw_d64`)

> Category: **Compression** | Language: **Swift 5.10+**

## Overview

Compresses byte-oriented text with the Lempel-Ziv-Welch dictionary scheme and reconstructs it from integer codes, growing the phrase dictionary on both encode and decode passes.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) greedy dictionary encoding plus O(M) dictionary decoding` |
| **Space Complexity** | `O(D) dictionary entries for D distinct phrases` |

## Mathematical & Safety Invariants

- Round-tripping any ASCII text through compress and expand reproduces the exact original string and the empty input produces an empty code stream.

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
