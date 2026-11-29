# Meet-in-the-Middle Subset Sum Solver & Counter (`meet_in_middle_subset_sw_d62`)

> Category: **Combinatorial Search** | Language: **Swift 5.10+**

## Overview

Splits a set into two halves, enumerates all subset sums of each half, and combines them by binary search or frequency lookup to test and count subset sums equal to a target.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(2^(N/2) log 2^(N/2)) split enumeration with binary search` |
| **Space Complexity** | `O(2^(N/2)) partial sums` |

## Mathematical & Safety Invariants

- Existence results agree with exhaustive enumeration and the counted number of subsets sums to the total subset count across all targets.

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
