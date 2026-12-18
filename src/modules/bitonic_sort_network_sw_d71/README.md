# Parallel Bitonic Sorting Network in Swift (`bitonic_sort_network_sw_d71`)

> Category: **Sorting Networks** | Language: **Swift 5.10+**

## Overview

Sorts an integer array by forming a bitonic sorting network over the next power-of-two padded length, recursively building bitonic halves and merging them with compare-exchange stages.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log^2 N) compare-exchange stages` |
| **Space Complexity** | `O(N) padded working array` |

## Mathematical & Safety Invariants

- The output matches the comparison-sorted input for every size including duplicates and empty input.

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
