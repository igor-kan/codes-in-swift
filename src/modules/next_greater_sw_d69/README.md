# Monotonic Stack Next Greater Element (`next_greater_sw_d69`)

> Category: **Array Algorithms** | Language: **Swift 5.10+**

## Overview

Reports for every position the nearest value to its right that is strictly greater by maintaining a decreasing monotonic stack of unresolved indices and draining it whenever a larger value arrives.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) amortized push and pop scan` |
| **Space Complexity** | `O(N) index stack and result array` |

## Mathematical & Safety Invariants

- Values without a greater successor return minus one and every reported successor is the nearest such value.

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
