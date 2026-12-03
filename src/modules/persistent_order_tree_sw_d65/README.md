# Persistent Segment Tree Range Order-Statistic Selector (`persistent_order_tree_sw_d65`)

> Category: **Persistent Structures** | Language: **Swift 5.10+**

## Overview

Builds one immutable prefix root per array element in a value-indexed segment tree, then answers k-th smallest queries on any subarray by subtracting two root node counts during a simultaneous descent.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log V) prefix-copy insertion and O(log V) range kth query` |
| **Space Complexity** | `O(N log V) path-copied nodes for value range V` |

## Mathematical & Safety Invariants

- Every range selection equals the k-th entry of the sorted subarray and earlier roots remain unchanged after later insertions.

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
