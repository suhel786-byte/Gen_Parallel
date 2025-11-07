# Ultra-Fast Random 3-Digit Number File Generator  
### High-Performance Bash Utility for Large Dataset Generation

**Author:** Suhel Baig  
**Role:** M.Tech | Systems & Performance Engineering  
**Objective:** Generate large files (100MB – 5GB+) containing random 3-digit numbers (100–999) with maximum speed and minimum CPU / I/O overhead.

---

## 🚀 Overview

This project demonstrates how a simple requirement — _“generate a file of random 3-digit numbers of X MB size”_ — evolves into a **high-performance, parallelized, zero-RAM-overhead solution**.

The script accepts a file size (in MB) and produces a dataset filled with random integers, one per line. It is optimized to run significantly faster than naive implementations.

---

## 🧠 Engineering Approach (Optimization Journey)

| Version | Method | Time (200 MB) | Limitation |
|---------|--------|---------------|-------------|
| v1 | AWK loop (sequential) | ~20–22s | CPU-bound, single core |
| v2 | `/dev/urandom` + digit filtering | ~14–16s | Wasted entropy, pipeline cost |
| v3 | `od` + integer modulus | ~20s | Still single-core |
| ✅ v4 (final) | **GNU Parallel + binary stream mapping** | **~3–6s** | Fully optimized |

Key lessons:  
- Text filtering is expensive → avoid conversions  
- `/dev/urandom` is extremely fast, bottleneck is CPU parsing  
- True performance gains come from **parallelism + streams**, not micro-optimizations

---

## 🔥 Final Architecture (v4 – Parallel)

