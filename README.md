# SYS5211 Project · Coral NPU (Chisel) – Analysis & ChiselTest

This repository is the starter kit for the **SYS5211 course project**. Your job is to **study the Google Coral NPU’s Chisel RTL** and **write unit tests (via [`chiseltest`](https://github.com/chipsalliance/chisel))** that exercise and _validate the behavior_ of individual modules (e.g., ALU, BRU, Decode, LSU, VRegfile, …).

> ✅ **Goal:** Learn to read unfamiliar RTL, reason about micro‑architectural behavior, and author focused tests that make failures obvious.

---

## Project Layout

The tree below shows the main directories you will touch. We’ve mirrored the upstream layout but kept the sbt build focused on the core RTL and your tests.

```
coralnpu_test/
├── build.sbt
├── project/
│   └── build.sbt / plugins.sbt            # sbt meta files
└── hdl/
    └── chisel/
        └── src/
            ├── common/                    # shared utilities & small helpers (e.g., Compat.scala, Library.scala)
            ├── coralnpu/
            │   ├── scalar/                # **right place to study scalar pipeline** (Alu, Bru, Decode, Lsu, Regfile, ...)
            │   └── vector/                # **right place to study vector pipeline** (VAlu, VLdSt, VRegfile, VDecode, ...)
            └── test/                      # ✅ **put your ChiselTest suites here** (e.g., AluSpec.scala, BruSpec.scala)
```

> **Modules to analyze:** under `hdl/chisel/src/coralnpu/{scalar,vector}`.  
> **Where to write tests:** `hdl/chisel/src/test` (already wired into sbt as the test source root).

---

## Build & Run Tests (sbt)

### Prerequisites

The project's configurations are already satisfied.

- Scala **2.13.14**
- chisel **5.3.0**
- chiseltest **5.0.2**

### Run all tests

```bash
sbt clean test
```

### Run one specific test

```bash
# Replace MySpec with your test class name (supports globs)
sbt "testOnly *MySpec"
```

Use `sbt "show Test/sources"` and `sbt "show Test/definedTests"` if sbt does not discover your tests.

---

## Writing Tests

Create your tests under: **`hdl/chisel/src/test`**. Each test should be a **class** (not an `object`) extending a ScalaTest style and `ChiselScalatestTester`.