---
name: rust-verify
description: >-
  Verifies Rust codebases using 2 step verification pipeline:
  correctness first (cargo check),
  followed by idiomatic quality (cargo clippy).
---

# Rust verification

Run both gates after Rust changes. Never blend compilation correctness with
code style.
Execute this skill in two strictly sequential phases:

1. Correctness Gate: (`cargo check`) — Is the program valid Rust?
2. Quality Gate: (`cargo clippy`) — Is the program idiomatic,
  safe, and performant?

## Phase 1: Correctness Gate (`cargo check`)

This checks that the project source files contain valid Rust code.

```bash
cargo check --all-targets --all-features
```

## Phase 2: Quality Gate (`cargo clippy`)

Enforce idiomatic conventions and detect common anti-patterns after the
correctness gate passes.

```bash
cargo clippy --all-targets --all-features -- -D warnings
```
