# Egg-Drop Minimal Trials (`egg_drop_sw_d69`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Computes the fewest droppings that determine the critical floor with a bounded number of eggs by accumulating the maximum number of floors coverable with each egg count and trial count.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(trials * eggs) incremental binomial coverage` |
| **Space Complexity** | `O(trials * eggs) trial coverage table` |

## Mathematical & Safety Invariants

- One egg needs linear trials, two eggs need the triangular-root count, and larger egg budgets never increase the answer.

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
