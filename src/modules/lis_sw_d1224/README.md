# Sendable O(N log N) Patience-Sorting LIS Length Solver (`lis_sw_d1224`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Computes the length of the longest strictly increasing subsequence in a value-type struct.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) binary-search tail array` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Strictly reversed array returns 1 and ascending returns N.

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
