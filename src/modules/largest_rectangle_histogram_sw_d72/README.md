# Largest Rectangle in Histogram via Monotonic Stack (`largest_rectangle_histogram_sw_d72`)

> Category: **Stacks** | Language: **Swift 5.10+**

## Overview

Finds the maximum axis-aligned rectangle area under a histogram by maintaining a non-decreasing stack of bar indices and flushing pop boundaries with a trailing zero sentinel.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) amortized push and pop over monotonic height indices` |
| **Space Complexity** | `O(N) index stack` |

## Mathematical & Safety Invariants

- The computed area equals the brute-force maximum of minimum-bar height times width over all contiguous bar intervals.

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
