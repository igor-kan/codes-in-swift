# Linked Binomial Heap Minimum Priority Queue (`binomial_heap_min_sw_d65`)

> Category: **Priority Queues** | Language: **Swift 5.10+**

## Overview

Maintains a minimum priority queue as a forest of binomial trees ordered by degree, melding singleton trees on insert and reversing the extracted root's children before a final union.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) insert and O(log N) extract-min amortized meld` |
| **Space Complexity** | `O(N) binomial trees with degree-ordered root list` |

## Mathematical & Safety Invariants

- Extract-min returns keys in nondecreasing order and the stored element count matches the number of live insertions.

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
