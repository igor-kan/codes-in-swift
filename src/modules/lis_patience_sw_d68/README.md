# Patience-Sorting Longest Increasing Subsequence Length (`lis_patience_sw_d68`)

> Category: **Array Algorithms** | Language: **Swift 5.10+**

## Overview

Computes the length of the longest strictly increasing subsequence by maintaining the minimal tail value for each achievable length and binary searching the insertion point for each element.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) binary-search tail replacement` |
| **Space Complexity** | `O(N) tail array` |

## Mathematical & Safety Invariants

- The length never exceeds the array size, is unchanged by appending a strictly larger element, and a strictly decreasing array has length one.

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
