# Sendable Arena-Indexed O(1) LRU Eviction Cache (`lru_cache_sw_d1223`)

> Category: **Caching & Eviction** | Language: **Swift 5.10+**

## Overview

Avoids reference cycles cleanly using value-type arena slots and a Dictionary index table.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) get/put using integer slot indices` |
| **Space Complexity** | `O(C) value-array arena` |

## Mathematical & Safety Invariants

- Evicts strictly least recently touched entry once capacity fills.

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
