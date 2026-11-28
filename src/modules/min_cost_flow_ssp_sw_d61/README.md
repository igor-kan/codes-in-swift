# Successive Shortest Path Minimum-Cost Maximum-Flow Solver (`min_cost_flow_ssp_sw_d61`)

> Category: **Network Flow** | Language: **Swift 5.10+**

## Overview

Computes a maximum s-t flow of minimum total cost by repeatedly finding the cheapest residual shortest path with negative-cost reverse arcs and augmenting the bottleneck capacity.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(F * V * E) SPFA augmenting-path rounds over residual arcs` |
| **Space Complexity** | `O(V + E) residual graph` |

## Mathematical & Safety Invariants

- Reported flow is maximal for the supplied capacities and re-routing reverse arcs yields no cheaper flow of equal value.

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
