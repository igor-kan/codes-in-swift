# Bitmask Backtracking Sudoku Solver (`sudoku_backtracking_sw_d66`)

> Category: **Constraint Search** | Language: **Swift 5.10+**

## Overview

Solves nine-by-nine Sudoku puzzles with depth-first backtracking that scans for the next empty cell, tests candidate digits against row, column, and box constraints, and restores the board on failure.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(9^(E)) worst-case search over E empty cells with constraint pruning` |
| **Space Complexity** | `O(81) mutable board plus recursion depth` |

## Mathematical & Safety Invariants

- A returned solution preserves every given clue and satisfies all row, column, and box uniqueness constraints.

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
