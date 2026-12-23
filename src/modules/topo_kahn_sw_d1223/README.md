# Cycle-Detecting Kahn Topological Dependency Scheduler (`topo_kahn_sw_d1223`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Computes valid linear execution orders for directed acyclic task graphs and returns nil when cycles exist.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V + E) indegree drain queue` |
| **Space Complexity** | `O(V + E)` |

## Mathematical & Safety Invariants

- Every directed edge points forward in the emitted topological array.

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
