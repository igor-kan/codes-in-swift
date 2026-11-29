# PageRank Damped Power-Iteration Ranker (`pagerank_power_sw_d62`)

> Category: **Graph Ranking** | Language: **Swift 5.10+**

## Overview

Computes PageRank scores with the damping factor by iteratively redistributing each node's score across out-links and spreading dangling mass uniformly until the ranking vector converges.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I * (V + E)) damped power iterations with dangling redistribution` |
| **Space Complexity** | `O(V + E)` |

## Mathematical & Safety Invariants

- Scores sum to one after every iteration and symmetric cycles yield the uniform stationary distribution.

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
