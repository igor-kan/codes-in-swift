# Lehmer Code Permutation Ranking in Swift (`permutation_rank_unrank_sw_d73`)

> Category: **Combinatorics** | Language: **Swift 5.10+**

## Overview

Maps permutations of N symbols to their zero-based lexicographic rank using Lehmer inversion counts and reconstructs permutations from ranks by factorial digits.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) inversion counting and factorial digit extraction` |
| **Space Complexity** | `O(N) available-element list` |

## Mathematical & Safety Invariants

- Unranking any valid rank recovers the original permutation exactly.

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
