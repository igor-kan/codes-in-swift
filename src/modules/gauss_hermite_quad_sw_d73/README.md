# Three-Point Gauss-Hermite Quadrature in Swift (`gauss_hermite_quad_sw_d73`)

> Category: **Numerical Integration** | Language: **Swift 5.10+**

## Overview

Integrates functions weighted by exp(-x^2) over the real line with the three-point Gauss-Hermite rule whose nodes and weights integrate degree-five polynomials exactly.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) fixed symmetric node evaluation` |
| **Space Complexity** | `O(1) accumulator state` |

## Mathematical & Safety Invariants

- Weights sum to sqrt(pi), odd integrands integrate to zero, and x^2 integrates to sqrt(pi)/2.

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
