# Iterative Bottom-Up Range-Sum Segment Tree Value Type (`segment_sum_sw_d1223`)

> Category: **Segment Trees** | Language: **Swift 5.10+**

## Overview

Provides a compact Sendable value-type segment tree without recursive pointer nodes.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) point replace and half-open [l, r) sum query` |
| **Space Complexity** | `O(2 * N)` |

## Mathematical & Safety Invariants

- Query sum matches scalar slice summation across arbitrary intervals.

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
