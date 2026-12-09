# Deterministic-Pivot Quickselect k-th Order Statistic (`quickselect_kth_sw_d68`)

> Category: **Selection Algorithms** | Language: **Swift 5.10+**

## Overview

Selects the k-th smallest element by partitioning a working copy around its last element and recursing only into the side that contains the target rank.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) average-case partition descent for a k-th element` |
| **Space Complexity** | `O(N) working copy with in-place partitioning` |

## Mathematical & Safety Invariants

- The selected value matches a full sort for every valid rank and out-of-range ranks return nil.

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
