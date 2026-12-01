# Skip List Ordered Set with Randomized Promotion (`skip_list_set_sw_d64`)

> Category: **Data Structures** | Language: **Swift 5.10+**

## Overview

Maintains an ordered integer set in a randomized multi-level linked structure where promoted nodes participate in higher express lanes, giving expected logarithmic membership, insertion, and removal.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(log N) expected search, insert, and delete` |
| **Space Complexity** | `O(N log N) expected node tower storage` |

## Mathematical & Safety Invariants

- Membership answers are always exact and the level-zero chain remains strictly increasing after every mutation.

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
