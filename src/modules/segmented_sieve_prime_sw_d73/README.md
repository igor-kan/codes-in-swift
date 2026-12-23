# Segmented Sieve Prime Enumeration in Swift (`segmented_sieve_prime_sw_d73`)

> Category: **Number Theory** | Language: **Swift 5.10+**

## Overview

Enumerates all primes in a bounded integer interval by sieving base primes up to the square root of the upper bound and marking multiples across the segment.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(sqrt(R) log log R + (R - L) log log R) segmented sieving` |
| **Space Complexity** | `O(sqrt(R) + R - L) marker arrays` |

## Mathematical & Safety Invariants

- Every returned value is prime inside the requested interval and no prime in the interval is omitted.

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
