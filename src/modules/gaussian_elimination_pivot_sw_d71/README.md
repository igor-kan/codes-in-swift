# Gaussian Elimination with Partial Pivoting Linear Solver (`gaussian_elimination_pivot_sw_d71`)

> Category: **Numerical Linear Algebra** | Language: **Swift 5.10+**

## Overview

Solves a dense square linear system by forward elimination with partial pivoting for numerical stability followed by upper-triangular back substitution, returning nil for singular matrices.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) elimination with O(N^2) back substitution` |
| **Space Complexity** | `O(N^2) working coefficient matrix` |

## Mathematical & Safety Invariants

- Non-singular systems satisfy the residual equation and diagonal systems recover their exact solution.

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
