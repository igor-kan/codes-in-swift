# Huffman Prefix Code Table Builder & Round-Trip Codec (`huffman_coding_sw_d62`)

> Category: **Data Compression** | Language: **Swift 5.10+**

## Overview

Builds an optimal prefix code from symbol frequencies by repeatedly merging the two lightest trees, then encodes text to a bit string and decodes it with a code-to-symbol table.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) node merges plus O(N) encode and decode passes` |
| **Space Complexity** | `O(N) code table and tree` |

## Mathematical & Safety Invariants

- Decoding an encoded string reproduces the original text and no symbol code is a prefix of another.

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
