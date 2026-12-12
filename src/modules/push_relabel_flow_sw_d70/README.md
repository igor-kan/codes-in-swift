# FIFO Push-Relabel Maximum Flow Solver (`push_relabel_flow_sw_d70`)

> Category: **Network Flow** | Language: **Swift 5.10+**

## Overview

Computes the maximum s-t flow by saturating the source edges into a preflow, applying admissible pushes when a vertex is one level above a residual neighbour, and relabelling otherwise.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V^2 * sqrt(E)) push-relabel with FIFO active queue` |
| **Space Complexity** | `O(V + E) excess, height, and residual capacity state` |

## Mathematical & Safety Invariants

- The returned flow respects every edge capacity and equals the minimum s-t cut value.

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
