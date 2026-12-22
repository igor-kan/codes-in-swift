# Russian Peasant Halving and Doubling Multiplication (`russian_peasant_multiply_sw_d72`)

> Category: **Arithmetic** | Language: **Swift 5.10+**

## Overview

Multiplies two signed integers by repeatedly halving the left magnitude, doubling the right magnitude, and accumulating the right value into a running sum whenever the current left bit is set.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log |A|) shift, conditional add, and doubling steps` |
| **Space Complexity** | `O(1) accumulator state` |

## Mathematical & Safety Invariants

- The result equals ordinary integer multiplication, including sign handling, zero, and commutativity.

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
