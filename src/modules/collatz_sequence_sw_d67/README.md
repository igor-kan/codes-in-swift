# Collatz Sequence Length Analyzer (`collatz_sequence_sw_d67`)

> Category: **Number Theory** | Language: **Swift 5.10+**

## Overview

Measures Collatz stopping behaviour by iterating the even-halving and odd-tripling recurrence from a start value until it reaches one, reporting term count and scanning a range for the longest chain.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(L) term generation for a sequence of length L` |
| **Space Complexity** | `O(1) running term and step count` |

## Mathematical & Safety Invariants

- Every positive start reaches one, the step count equals the term count minus one, and zero reports an empty chain.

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
