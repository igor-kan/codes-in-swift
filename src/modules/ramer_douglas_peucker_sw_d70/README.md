# Ramer-Douglas-Peucker Polyline Simplifier (`ramer_douglas_peucker_sw_d70`)

> Category: **Computational Geometry** | Language: **Swift 5.10+**

## Overview

Simplifies a polyline by discarding points whose perpendicular distance to the current chord stays below a tolerance, recursively refining the segments that exceed it while always retaining both endpoints.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) average recursive segment splitting, O(N^2) worst case` |
| **Space Complexity** | `O(N) keep flags and explicit segment stack` |

## Mathematical & Safety Invariants

- Collinear runs collapse to their endpoints and every retained vertex exceeds the tolerance on its chord.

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
