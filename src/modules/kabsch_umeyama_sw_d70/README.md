# Kabsch-Umeyama 2D Similarity Alignment (`kabsch_umeyama_sw_d70`)

> Category: **Geometric Registration** | Language: **Swift 5.10+**

## Overview

Recovers the optimal scale, rotation, and translation mapping a source point set onto a target set by centring both clouds, accumulating the two rotation moments, and solving the similarity normal equations in closed form.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) centred covariance accumulation plus O(1) closed-form extraction` |
| **Space Complexity** | `O(N) paired input point storage` |

## Mathematical & Safety Invariants

- Exact similarity-generated targets are recovered to machine precision and the identity map is reproduced.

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
