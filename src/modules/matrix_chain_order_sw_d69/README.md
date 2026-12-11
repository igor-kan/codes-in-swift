# Matrix Chain Multiplication Cost (`matrix_chain_order_sw_d69`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Finds the minimum scalar-multiplication count for a product of matrices by filling an interval table where each split combines the two sub-chains with the outer dimension product.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) interval dynamic program over N matrices` |
| **Space Complexity** | `O(N^2) cost table` |

## Mathematical & Safety Invariants

- The optimum matches exhaustive split search on small chains and a single matrix costs zero.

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
