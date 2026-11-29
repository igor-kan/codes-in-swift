# Lomuto Quickselect K-th Order Statistic Finder (`quickselect_kth_sw_d62`)

> Category: **Selection** | Language: **Swift 5.10+**

## Overview

Returns the k-th smallest element of an unsorted array by partially sorting with Lomuto partitioning and discarding the half of the range that cannot contain the target rank.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) expected partition scans per query` |
| **Space Complexity** | `O(N) working copy` |

## Mathematical & Safety Invariants

- The k-th result equals the sorted array entry at k and out-of-range ranks return nil.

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
