# Tarjan Articulation Points and Bridge Detector (`articulation_bridges_sw_d64`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Finds cut vertices and bridges of an undirected graph in one depth-first traversal by comparing discovery times with the low-link values returned from recursive subtrees.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V + E) single DFS discovery and low-link pass` |
| **Space Complexity** | `O(V + E) adjacency and low-link arrays` |

## Mathematical & Safety Invariants

- Every bridge disconnects its endpoints when removed and every articulation point strictly increases the number of connected components when removed.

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
