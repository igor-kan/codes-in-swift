# Sendable Fenwick Binary Indexed Tree for Prefix & Range Sums (`fenwick_sw_d1223`)

> Category: **Range Queries** | Language: **Swift 5.10+**

## Overview

Maintains prefix sums inside a contiguous Swift Int array supporting O(log N) updates and interval queries.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) additive point update and closed range query` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Closed range sums match direct summation across updated elements.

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
