# Symmetric LDLT Factorization in Swift (`cholesky_ldlt_sw_d73`)

> Category: **Numerical Linear Algebra** | Language: **Swift 5.10+**

## Overview

Factorizes symmetric positive-definite matrices as L * D * L^T with unit lower triangular L and positive diagonal D, then solves systems by three triangular sweeps.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) symmetric elimination with one diagonal pivot per column` |
| **Space Complexity** | `O(N^2) lower and diagonal storage` |

## Mathematical & Safety Invariants

- Reconstructing L * D * L^T matches the input matrix and solves satisfy A * x = b.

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
