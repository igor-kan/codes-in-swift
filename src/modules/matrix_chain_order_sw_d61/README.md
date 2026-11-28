# Interval DP Optimal Matrix Chain Parenthesization Cost (`matrix_chain_order_sw_d61`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Computes the minimum number of scalar multiplications needed to parenthesize a chain of matrices with the supplied dimension vector using bottom-up interval dynamic programming.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) split enumeration over an interval cost table` |
| **Space Complexity** | `O(N^2) dynamic programming table` |

## Mathematical & Safety Invariants

- Optimal cost matches exhaustive parenthesization enumeration and single-matrix chains cost zero.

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
