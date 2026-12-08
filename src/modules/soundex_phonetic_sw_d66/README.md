# Soundex Phonetic Name Encoder (`soundex_phonetic_sw_d66`)

> Category: **String Algorithms** | Language: **Swift 5.10+**

## Overview

Encodes surnames with the Soundex phonetic scheme, retaining the leading letter, mapping consonant classes to numeric codes, suppressing repeated codes, and padding the result to the canonical four-character form.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single scan over an N-character name` |
| **Space Complexity** | `O(1) accumulator plus the four-character result` |

## Mathematical & Safety Invariants

- Names that differ only in case encode identically and every non-empty encoding is one letter followed by three digits.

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
