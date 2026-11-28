# Ternary Elimination Search for Unimodal Extrema (`ternary_search_unimodal_sw_d61`)

> Category: **Search Algorithms** | Language: **Swift 5.10+**

## Overview

Locates the maximizing index of a unimodal array by comparing two interior thirds and discarding the guaranteed-worse outer region on each iteration.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) interval reduction with two interior probes` |
| **Space Complexity** | `O(1) extra storage` |

## Mathematical & Safety Invariants

- Returned index attains the maximum value and is consistent across strictly increasing, decreasing, and plateau profiles.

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
