# Bidirectional Cocktail Shaker Sort in Swift (`cocktail_shaker_sort_sw_d72`)

> Category: **Sorting** | Language: **Swift 5.10+**

## Overview

Sorts an integer array by alternating forward and backward adjacent compare-swap passes, shrinking both bounds and terminating early when a full pass makes no swaps.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) worst-case two-way bubble passes with early-exit detection` |
| **Space Complexity** | `O(N) output array` |

## Mathematical & Safety Invariants

- The sorted output is a permutation of the input equal to the comparison-sorted sequence for all sizes and duplicates.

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
