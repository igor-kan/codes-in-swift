# Modular Caesar Shift Cipher (`caesar_cipher_sw_d67`)

> Category: **Cryptography** | Language: **Swift 5.10+**

## Overview

Applies a Caesar substitution to ASCII letters with the shift reduced modulo twenty-six, wrapping within the upper and lower alphabets while leaving digits, punctuation, and spaces untouched.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single pass over N UTF-8 bytes` |
| **Space Complexity** | `O(N) output buffer with constant key state` |

## Mathematical & Safety Invariants

- Encoding with a key and decoding with the same key returns the input and non-letter characters are never altered.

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
