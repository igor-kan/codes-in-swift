# Edmonds Blossom General Graph Maximum Matching (`edmonds_blossom_matching_sw_d65`)

> Category: **Graph Matching** | Language: **Swift 5.10+**

## Overview

Finds a maximum cardinality matching in a general undirected graph with Edmonds' blossom algorithm, contracting odd alternating cycles through a lowest-common-ancestor operation whenever a non-tree edge closes a blossom.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V^3) alternating-tree search with blossom contraction` |
| **Space Complexity** | `O(V + E) adjacency, matching, parent, and base arrays` |

## Mathematical & Safety Invariants

- Every reported matched pair is an edge and no vertex appears in more than one pair, with augmenting searches repeated until none remain.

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
