# Miller-Rabin Deterministic 64-Bit Primality Tester (`miller_rabin_prime_sw_d64`)

> Category: **Number Theory** | Language: **Swift 5.10+**

## Overview

Decides primality of 64-bit integers with the Miller-Rabin strong probable-prime test over a fixed witness set, decomposing N-1 into an odd part and repeatedly squaring modular residues.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K log^2 N) modular exponentiations over K witnesses` |
| **Space Complexity** | `O(1) auxiliary state` |

## Mathematical & Safety Invariants

- Every returned prime survives all witness rounds and every composite is rejected by at least one witness in the configured set.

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
