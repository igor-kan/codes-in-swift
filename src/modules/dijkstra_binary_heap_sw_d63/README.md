# Dijkstra Shortest Paths with a Binary Min-Heap (`dijkstra_binary_heap_sw_d63`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Computes single-source shortest-path distances on a non-negative weighted adjacency list with a lazy binary min-heap that discards stale frontier entries.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O((V + E) log V) heap-driven edge relaxation` |
| **Space Complexity** | `O(V) distances plus O(E) heap entries` |

## Mathematical & Safety Invariants

- Distances satisfy the relaxation inequality on every edge and unreachable vertices retain the sentinel infinity value.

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
