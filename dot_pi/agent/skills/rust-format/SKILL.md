---
name: rust-format
description: >-
  Format Rust source files and catch AST parse errors.
  Use after making code edits in Rust projects.
---

# Rust format

After Rust edits, run:

```bash
cargo fmt --all -- --check
```

If the check fails, run `cargo fmt --all`, then rerun the check.
