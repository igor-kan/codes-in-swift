# Tarjan Strongly Connected Components (`tarjan_scc_sw_d69`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Counts strongly connected components of a directed graph with Tarjan's low-link depth-first search, popping a stack segment whenever a vertex is the root of its component.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V + E) single depth-first pass with low-link values` |
| **Space Complexity** | `O(V + E) index, low-link, stack, and adjacency storage` |

## Mathematical & Safety Invariants

- Every directed cycle collapses to one component and acyclic graphs have one component per vertex.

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
