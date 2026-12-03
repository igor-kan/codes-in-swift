# Booth Lexicographically Minimal String Rotation Scanner (`booth_min_rotation_sw_d65`)

> Category: **String Algorithms** | Language: **Swift 5.10+**

## Overview

Finds the starting offset of the lexicographically smallest cyclic rotation of a string with Booth's linear-time failure-function algorithm, then materializes that rotation for direct comparison.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) failure-function scan over the doubled string` |
| **Space Complexity** | `O(N) doubled character and failure arrays` |

## Mathematical & Safety Invariants

- The reported rotation is the minimum over all cyclic shifts and matches a brute-force minimum for short strings.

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
