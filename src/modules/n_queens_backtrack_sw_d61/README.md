# Bitmask N-Queens Backtracking Solution Counter (`n_queens_backtrack_sw_d61`)

> Category: **Backtracking** | Language: **Swift 5.10+**

## Overview

Counts all non-attacking placements of N queens on an N by N board by recursing over available columns and shifting column and diagonal occupancy bitmasks.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N!) pruned backtracking with O(1) occupancy bitmasks` |
| **Space Complexity** | `O(N) recursion depth plus three occupancy words` |

## Mathematical & Safety Invariants

- Counts match known totals for small boards and impossible widths two and three admit no placement.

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
