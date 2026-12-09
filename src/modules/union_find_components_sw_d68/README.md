# Union-Find Disjoint Set Component Counter (`union_find_components_sw_d68`)

> Category: **Graph Algorithms** | Language: **Swift 5.10+**

## Overview

Counts connected components of an undirected graph with union by rank and full path compression, decrementing a live component tally on every successful merge.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(E * alpha(V)) near-constant amortised union and find` |
| **Space Complexity** | `O(V) parent and rank arrays` |

## Mathematical & Safety Invariants

- An empty edge set has one component per vertex and every merge can only decrease or preserve the component count.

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
