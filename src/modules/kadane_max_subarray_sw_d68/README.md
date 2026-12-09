# Kadane Maximum Subarray Sum and Span Finder (`kadane_max_subarray_sw_d68`)

> Category: **Array Algorithms** | Language: **Swift 5.10+**

## Overview

Finds the contiguous subarray with the largest total by extending the running sum while it stays non-negative and restarting at each element otherwise, retaining the best sum and its inclusive index span.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single pass tracking a running best sum` |
| **Space Complexity** | `O(1) state plus result struct` |

## Mathematical & Safety Invariants

- The reported span sums exactly to the best value and a single-element array returns that element.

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
