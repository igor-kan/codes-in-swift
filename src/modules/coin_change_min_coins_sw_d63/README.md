# Coin Change Minimum-Coin and Combination Counter (`coin_change_min_coins_sw_d63`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Computes the fewest coins needed to form an amount and, separately, the number of distinct coin combinations, using an unbounded-knapsack dynamic-programming recurrence over the amount axis.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(A * K) amount-by-coin dynamic-programming sweep` |
| **Space Complexity** | `O(A) rolling amount table` |

## Mathematical & Safety Invariants

- The minimum-coin result reconstructs a valid combination or reports impossibility, and the way count matches exhaustive enumeration on small amounts.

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
