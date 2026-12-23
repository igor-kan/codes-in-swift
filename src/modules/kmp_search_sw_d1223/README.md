# Sendable Byte-Array Knuth-Morris-Pratt Pattern Matcher (`kmp_search_sw_d1223`)

> Category: **String Matching** | Language: **Swift 5.10+**

## Overview

Scans UTF-8 byte arrays using KMP failure links returning all overlapping match start positions.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N + M) zero-backtracking LPS array scan` |
| **Space Complexity** | `O(M)` |

## Mathematical & Safety Invariants

- Every match offset matches exact byte slice equality.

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
