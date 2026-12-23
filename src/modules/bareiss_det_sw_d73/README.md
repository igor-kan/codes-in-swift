# Fraction-Free Bareiss Determinant in Swift (`bareiss_det_sw_d73`)

> Category: **Numerical Linear Algebra** | Language: **Swift 5.10+**

## Overview

Computes determinants with Bareiss fraction-free Gaussian elimination, tracking row swap sign and returning zero when a pivot column is rank deficient.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) fraction-free elimination with exact divisions` |
| **Space Complexity** | `O(N^2) working matrix` |

## Mathematical & Safety Invariants

- Integer-valued determinants match exact Leibniz values and row swaps negate the determinant.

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
