# Longest Common Subsequence Length Table (`lcs_length_sw_d68`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Measures the longest common subsequence of two strings by filling a rolling dynamic-programming row where matching characters extend the diagonal and mismatches carry the better of the vertical and horizontal neighbours.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M * N) rolling-row longest common subsequence length` |
| **Space Complexity** | `O(N) single rolling row` |

## Mathematical & Safety Invariants

- The length is symmetric, never exceeds either input length, and equals the full length for identical strings.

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
