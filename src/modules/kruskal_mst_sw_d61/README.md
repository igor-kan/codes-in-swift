# Kruskal Sorted-Edge Minimum Spanning Forest (`kruskal_mst_sw_d61`)

> Category: **Graph Spanning Trees** | Language: **Swift 5.10+**

## Overview

Builds a minimum spanning forest by sorting edges by weight and greedily accepting every edge whose endpoints lie in different disjoint-set components.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(E log E) edge sort plus near-constant union-find merges` |
| **Space Complexity** | `O(V + E) parent and edge storage` |

## Mathematical & Safety Invariants

- Accepted edges form an acyclic forest, a connected graph yields exactly V - 1 edges, and total weight is minimal.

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
