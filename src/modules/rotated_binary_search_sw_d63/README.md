# Rotated Sorted Array Binary Search and Minimum Finder (`rotated_binary_search_sw_d63`)

> Category: **Search** | Language: **Swift 5.10+**

## Overview

Searches a target inside a sorted array that has been cyclically rotated, deciding at each step which half remains monotonically ordered, and separately locates the rotation minimum.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) pivoted binary search per query` |
| **Space Complexity** | `O(1) auxiliary state` |

## Mathematical & Safety Invariants

- A found index always holds the target and the minimum finder returns the smallest element of any rotation.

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
