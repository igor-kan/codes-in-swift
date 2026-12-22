# Pollard p Minus One Integer Factorization (`pollard_pm1_factor_sw_d72`)

> Category: **Number Theory** | Language: **Swift 5.10+**

## Overview

Finds a nontrivial factor of a composite integer n by accumulating a = 2^(j!) mod n for j up to a smoothness bound and testing gcd(a - 1, n).

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(B log B) modular squarings over smoothness bound B plus Euclidean gcd` |
| **Space Complexity** | `O(log N) state` |

## Mathematical & Safety Invariants

- Every returned factor divides n strictly between 1 and n, and prime or smoothness-resistant inputs return nil.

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
