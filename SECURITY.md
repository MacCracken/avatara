# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability, please report it responsibly:

1. **Do not** open a public issue
2. Email: security@agnos.dev
3. Include: description, reproduction steps, potential impact

We will respond within 48 hours and aim to release a fix within 7 days.

## Supported Versions

Support tracks the current minor of the 2.x line. `VERSION` is the single source of truth for the
current release.

| Version | Supported | Notes |
|---------|-----------|-------|
| 2.17.x  | Yes       | Current release line (Cyrius) |
| 2.0–2.16 | No       | Fixes land in the current 2.x minor — upgrade |
| 1.0.x   | No        | Rust implementation, retired at the v2.0.0 Cyrius port ([ADR-006](docs/architecture/adr/006-cyrius-port.md)) |

## Scope

avatara is a data library: it computes archetype profiles in memory and returns plain f64 and enum
values. It opens no sockets, reads no files at runtime, and takes no untrusted input beyond the
archetype and tradition names passed to its lookup and query functions, and the JSON its reader
decodes (below).

- **Dependencies.** Zero external dependencies except sakshi (logging). The one exception is bayan,
  used only by the opt-in JSON bundle `dist/avatara-json.cyr`; `dist/avatara.cyr` never calls it. The
  Cyrius stdlib is vendored from the toolchain snapshot pinned in `cyrius.cyml` `[package].cyrius`.
- **JSON input** (`profile_from_json` / `profile_from_json_text`, [ADR-011](docs/architecture/adr/011-json-profile-codec.md))
  is avatara's one deserialization surface. Nesting is capped at 128 by bayan's parser, and the
  decoder recurses two levels, no deeper. Strings holding U+0000, bytes that are not UTF-8, raw control
  bytes in the text, and numbers that overflow f64 in a field of the profile are all refused with an
  `Err`, never stored. Values are not range-checked: run `validate_profile()` on a decoded profile before
  trusting its weights.
  The parse tree is heap-allocated in proportion to the input. If an oversized document exhausts the
  heap, bayan's parser reports it as a parse error, while avatara's own allocations abort
  ([ADR-009](docs/architecture/adr/009-checked-allocation-policy.md)). Bound the input size before
  decoding untrusted text.
- **Allocation.** avatara checks every allocation it asks for, and one that is refused ends the process
  with a diagnostic and status 134, rather than returning a null that would be dereferenced
  ([ADR-009](docs/architecture/adr/009-checked-allocation-policy.md), CWE-690). `xalloc(n)` and
  `_av_vec_new()` do so on the ordinary heap, `_av_keep_alloc` and `_av_keep_vec` on the freelist heap.
  Growth inside the vendored Cyrius stdlib (`vec_push`, `str_builder_add`) is the stdlib's own; refused,
  it ends the process too, with the stdlib's message and status 1. Up to 2.17.0 a refused `vec_new()` was
  not checked, and the library wrote through the null. `tests/oom.tcyr` covers each of these: it refuses
  the library's requests one at a time and looks at how the process ended.
- **Memory the library keeps.** What it keeps between calls, the `all_*()` collections and the history
  mappings, lies on the freelist heap, out of reach of a caller's `alloc_reset()` or `alloc_push()` scope.
  Up to 2.17.0 it lay on the caller's heap, and either call left the library reading memory the program
  had reused (CWE-416); `tests/kept_scope.tcyr` and `tests/kept_reset.tcyr` cover it. The vec an
  `all_*()` call answers is the kept one, not a copy. A program that pushes onto it does so with
  `vec_push_a(fl_allocator(), v, p)`: plain `vec_push()` moves a full vec to the ordinary heap or the open
  scope, and the elements are lost when the program takes that memory back.
- **NULL string fields.** `profile_new()` leaves a profile's five string fields NULL and
  `validate_profile()` validates field ranges rather than string presence, so every read of a profile
  string goes through `safe_strlen` / `safe_streq`. Seven public functions dereferenced NULL on a
  validated profile before 2.14.3 (CWE-476); a regression test covers each.
- **Memory safety is convention-enforced.** Cyrius has no borrow checker
  ([ADR-006](docs/architecture/adr/006-cyrius-port.md)), so bounds and null handling are the
  contributor's responsibility. Reports of out-of-bounds reads, null dereferences or unchecked
  allocations in `src/` are in scope.
- **`dist/avatara.cyr`** and **`dist/avatara-json.cyr`** are the committed consumer bundles, generated
  from `src/` by `cyrius distlib --all --no-default-features`.
  Report issues against `src/`; the bundle is regenerated, not patched.
