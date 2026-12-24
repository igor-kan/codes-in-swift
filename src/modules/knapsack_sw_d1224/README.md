# Sendable Space-Compressed 0/1 Knapsack Optimizer (`knapsack_sw_d1224`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Solves binary knapsack maximization cleanly in O(W) memory.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * W) descending-capacity 1D transition` |
| **Space Complexity** | `O(W)` |

## Mathematical & Safety Invariants

- Matches exact optimal value under strict weight capacity.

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
