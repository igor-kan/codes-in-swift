# Dial Bucket-Queue Shortest Paths for Small Integer Weights (`dial_bucket_shortest_sw_d71`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Computes single-source shortest path distances on non-negative integer weighted graphs by distributing relaxations into cyclic distance buckets indexed by path cost.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(E + V * C) bucket-scanning shortest paths with bounded weights` |
| **Space Complexity** | `O(V * C) bucket storage and O(V) distances` |

## Mathematical & Safety Invariants

- Distances match the shortest path metric, respect triangle inequalities, and unreachable vertices report minus one.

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
