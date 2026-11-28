# Two-Dimensional Perlin Gradient Noise Field (`perlin_gradient_noise_sw_d61`)

> Category: **Procedural Generation** | Language: **Swift 5.10+**

## Overview

Produces smooth deterministic gradient noise by hashing integer lattice corners, interpolating faded gradients, and blending the four corner contributions bilinearly.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) lattice interpolation per sample point` |
| **Space Complexity** | `O(1) permutation table with 512 entries` |

## Mathematical & Safety Invariants

- Lattice-aligned samples vanish exactly and every sampled value stays within the gradient noise amplitude bound.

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
