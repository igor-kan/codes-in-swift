# Prim Minimum Spanning Forest (`prim_mst_sw_d69`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Builds a minimum spanning forest by growing one tree at a time from each unvisited root, repeatedly settling the cheapest frontier vertex and relaxing its incident edges.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V^2) dense adjacency scan per component` |
| **Space Complexity** | `O(V + E) adjacency lists and best-edge array` |

## Mathematical & Safety Invariants

- A connected graph yields the minimum spanning tree weight and isolated vertices contribute nothing.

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
