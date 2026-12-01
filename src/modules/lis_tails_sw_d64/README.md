# Patience Tails Longest Increasing Subsequence Length (`lis_tails_sw_d64`)

> Category: **Dynamic Programming** | Language: **Swift 5.10+**

## Overview

Computes the longest strictly increasing subsequence with the patience-tails method, replacing the first tail not smaller than each value and recording predecessor links for an optimal reconstruction.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) tails-array binary search per element` |
| **Space Complexity** | `O(N) tails buffer plus O(N) reconstruction links` |

## Mathematical & Safety Invariants

- The reported length equals the optimal subsequence length and the reconstructed sequence is strictly increasing and drawn from the input order.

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
