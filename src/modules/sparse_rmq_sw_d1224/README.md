# Sendable Idempotent Sparse Table for O(1) Range Minimum Queries (`sparse_rmq_sw_d1224`)

> Category: **Range Queries** | Language: **Swift 5.10+**

## Overview

Answers arbitrary closed minimum queries in constant time using precomputed power-of-two blocks.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) build and O(1) closed-range RMQ` |
| **Space Complexity** | `O(N log N)` |

## Mathematical & Safety Invariants

- Query(l, r) equals exact slice minimum across every closed interval.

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
