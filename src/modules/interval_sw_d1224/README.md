# Sendable Sweepline Closed-Interval Disjoint Union Merger (`interval_sw_d1224`)

> Category: **Interval Algorithms** | Language: **Swift 5.10+**

## Overview

Merges overlapping closed intervals into minimal sorted disjoint spans.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) sort and linear merge` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Merged output spans are strictly disjoint and ordered ascending.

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
