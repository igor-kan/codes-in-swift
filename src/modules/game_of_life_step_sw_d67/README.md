# Conway Game-of-Life Single Generation Stepper (`game_of_life_step_sw_d67`)

> Category: **Cellular Automata** | Language: **Swift 5.10+**

## Overview

Advances a Conway Game of Life board one generation by counting the eight orthogonal and diagonal neighbours of every cell and applying the birth and survival rules with bounded edges.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(R * C) neighbour counting over an R by C Boolean grid` |
| **Space Complexity** | `O(R * C) next-generation grid` |

## Mathematical & Safety Invariants

- A two-by-two block stays fixed and a three-cell blinker keeps constant population while oscillating.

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
