# Recursive Karatsuba Integer Multiplication (`karatsuba_bigint_sw_d71`)

> Category: **Divide and Conquer** | Language: **Swift 5.10+**

## Overview

Multiplies two unsigned 64-bit integers recursively by halving their bit width, computing three smaller products, and recombining them with shifts and additions.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^1.585) three-way recursive limb splitting` |
| **Space Complexity** | `O(log N) recursion stack` |

## Mathematical & Safety Invariants

- The product matches schoolbook multiplication and satisfies commutativity and distributivity on test ranges.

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
