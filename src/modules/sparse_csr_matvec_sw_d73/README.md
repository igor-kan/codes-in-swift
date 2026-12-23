# Compressed Sparse Row Matrix-Vector Product in Swift (`sparse_csr_matvec_sw_d73`)

> Category: **Sparse Linear Algebra** | Language: **Swift 5.10+**

## Overview

Converts dense matrices into compressed sparse row storage by skipping zero entries and computes sparse matrix-vector products by iterating each row segment.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(NNZ + M) row-wise sparse dot products` |
| **Space Complexity** | `O(NNZ + M) compressed row arrays` |

## Mathematical & Safety Invariants

- Sparse products equal dense products for tested inputs and zero rows contribute nothing.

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
