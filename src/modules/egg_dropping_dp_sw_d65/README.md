# Egg Dropping Minimax Trial Dynamic Program (`egg_dropping_dp_sw_d65`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Determines the minimum worst-case number of trials needed to find the highest safe floor given a limited number of eggs and floors, taking the maximum of the broken and safe branches at every split.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(E * F^2) interval minimax relaxation over E eggs and F floors` |
| **Space Complexity** | `O(E * F) trial-count table` |

## Mathematical & Safety Invariants

- With one egg the answer equals the floor count, zero floors require zero trials, and the answer is nondecreasing in the number of floors.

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
