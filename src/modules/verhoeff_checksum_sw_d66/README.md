# Verhoeff Dihedral-Group Checksum Validator (`verhoeff_checksum_sw_d66`)

> Category: **Error Detection** | Language: **Swift 5.10+**

## Overview

Computes Verhoeff checksums over the dihedral group of order ten, permuting each digit by its distance from the right and folding it into a running group product so that single substitutions and adjacent swaps are detected.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) permuted multiplication pass over an N-digit number` |
| **Space Complexity** | `O(1) group state plus fixed multiplication and permutation tables` |

## Mathematical & Safety Invariants

- A payload completed with its Verhoeff check digit validates, and mutating its final digit always invalidates the number.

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
