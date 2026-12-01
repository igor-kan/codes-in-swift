# Bellman-Ford Shortest Paths with Negative-Cycle Detection (`bellman_ford_shortest_sw_d64`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Computes single-source shortest paths in a directed graph with possibly negative edge weights by running V-1 global relaxation rounds and then one extra round that flags a reachable negative cycle.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V * E) edge relaxation rounds` |
| **Space Complexity** | `O(V + E) distance and edge buffers` |

## Mathematical & Safety Invariants

- Relaxed distances satisfy every edge inequality when no negative cycle exists and unreachable vertices retain the sentinel infinity value.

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
