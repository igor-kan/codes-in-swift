# Sendable Double-Hashed Compact UInt64 Bloom Filter (`bloom_bits_sw_d1223`)

> Category: **Probabilistic Membership** | Language: **Swift 5.10+**

## Overview

Tracks approximate membership over UInt64 keys using double-hashing combinations inside a contiguous bitset.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(k) SplitMix64 derived bit probes` |
| **Space Complexity** | `O(W) 64-bit words` |

## Mathematical & Safety Invariants

- Zero false negatives guaranteed across all inserted elements.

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
