# Needleman-Wunsch Global Sequence Alignment (`needleman_wunsch_align_sw_d61`)

> Category: **Bioinformatics** | Language: **Swift 5.10+**

## Overview

Aligns two residue sequences end to end with affine-free gap penalties by filling a similarity matrix and tracing back the optimal mix of matches, mismatches, and gaps.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * M) dynamic programming over residue pairs` |
| **Space Complexity** | `O(N * M) score matrix plus O(N + M) traceback` |

## Mathematical & Safety Invariants

- Aligned strings have equal length, the reported score matches their recomputed score, and swapping inputs preserves the optimum.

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
