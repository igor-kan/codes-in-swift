# Zero-One Knapsack Dynamic Programming Solver (`knapsack_01_dp_sw_d63`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Solves the zero-one knapsack problem by filling a capacity-indexed dynamic-programming table item by item and reconstructing the chosen item indices from the table differences.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * C) item-by-capacity table fill plus O(N) reconstruction` |
| **Space Complexity** | `O(N * C) DP table` |

## Mathematical & Safety Invariants

- Chosen items fit within the capacity and their total value equals the reported optimum.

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
