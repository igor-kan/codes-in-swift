# Smith-Waterman Local Sequence Alignment Scorer (`smith_waterman_align_sw_d66`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Computes the best local alignment between two sequences with the Smith-Waterman recurrence, clipping negative prefixes to zero and tracing the maximum-scoring cell backwards to recover the aligned subsequence boundaries.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M * N) dynamic-programming tableau over sequence lengths M and N` |
| **Space Complexity** | `O(M * N) score matrix with constant traceback state` |

## Mathematical & Safety Invariants

- Identical sequences align to a score of length times the match reward and the score is unchanged when the two inputs are exchanged.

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
