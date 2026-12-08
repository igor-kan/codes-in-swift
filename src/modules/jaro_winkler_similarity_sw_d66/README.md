# Jaro-Winkler String Similarity Scorer (`jaro_winkler_similarity_sw_d66`)

> Category: **String Algorithms** | Language: **Swift 5.10+**

## Overview

Measures edit similarity with the Jaro matching-window statistic and adds the Winkler common-prefix bonus, scoring transpositions and near-miss character matches instead of requiring contiguous equality.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * W) matched-window scan over string length N and window width W` |
| **Space Complexity** | `O(N) match flags for both strings` |

## Mathematical & Safety Invariants

- Identical strings score one, the score is symmetric for equal-length inputs, and the Winkler variant never falls below the plain Jaro value.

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
