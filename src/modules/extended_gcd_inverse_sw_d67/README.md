# Extended Euclidean Modular Inverse Solver (`extended_gcd_inverse_sw_d67`)

> Category: **Number Theory** | Language: **Swift 5.10+**

## Overview

Computes the greatest common divisor together with the Bezout coefficients via the iterative extended Euclidean algorithm and derives modular inverses when the input is coprime to the modulus.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log min(a, b)) iterative quotients` |
| **Space Complexity** | `O(1) coefficient state` |

## Mathematical & Safety Invariants

- The Bezout identity a*x + b*y equals the gcd and every reported inverse satisfies a*inv is one modulo m.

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
