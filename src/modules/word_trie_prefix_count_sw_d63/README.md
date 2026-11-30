# Word Trie with Exact and Prefix Frequency Queries (`word_trie_prefix_count_sw_d63`)

> Category: **Data Structures** | Language: **Swift 5.10+**

## Overview

Stores strings in a character trie where each terminal node counts exact insertions, answering exact-match counts in linear key length and prefix counts by walking the prefix subtree.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(L) insert and O(L + output) prefix subtree scan` |
| **Space Complexity** | `O(total characters) trie nodes` |

## Mathematical & Safety Invariants

- Exact counts match the number of insertions and prefix counts equal the number of stored words starting with that prefix.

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
