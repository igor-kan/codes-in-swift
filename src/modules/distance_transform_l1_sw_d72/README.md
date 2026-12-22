# Two-Pass Manhattan Distance Transform on Grids (`distance_transform_l1_sw_d72`)

> Category: **Image Processing** | Language: **Swift 5.10+**

## Overview

Computes Manhattan distance from every grid cell to the nearest zero-valued seed using two dynamic-programming sweeps over four-neighbor directions, returning minus one when no seed exists.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(R * C) forward and backward chamfer relaxation passes` |
| **Space Complexity** | `O(R * C) distance grid` |

## Mathematical & Safety Invariants

- Each distance matches the minimum Manhattan distance to any seed and adjacent finite distances differ by at most one.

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
