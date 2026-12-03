# Johnson Reweighted All-Pairs Shortest Paths (`johnson_apsp_sw_d65`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Computes all-pairs shortest paths on sparse directed graphs with possibly negative edges by running Bellman-Ford from a virtual source to derive potentials, reweighting every edge nonnegative, then running one Dijkstra search per source.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V * E) Bellman-Ford reweight plus O(V * (V^2 + E)) Dijkstra sources` |
| **Space Complexity** | `O(V^2 + E) distance matrix and reweighted adjacency` |

## Mathematical & Safety Invariants

- Reweighted distances recover the true shortest paths without negative cycles and a reachable negative cycle is reported explicitly.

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
