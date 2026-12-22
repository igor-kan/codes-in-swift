# Gale-Shapley Deferred Acceptance Stable Matching (`stable_marriage_sw_d72`)

> Category: **Matching** | Language: **Swift 5.10+**

## Overview

Computes a man-optimal stable perfect matching for two equal-sized groups by having each free proposer visit partners in preference order while receivers hold their best offer so far.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) proposal rejections across complete preference lists` |
| **Space Complexity** | `O(N^2) preference rank tables` |

## Mathematical & Safety Invariants

- The returned matching is a perfect bijection with no blocking pair relative to both preference profiles.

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
