# Avatara — Claude Code Instructions

## Project Identity

**Avatara** (Sanskrit: अवतार — descent of the divine) — Divine archetype engine: theological and mythological personality mapping across traditions

- **Language**: Cyrius (ported from Rust in v2.0)
- **License**: GPL-3.0-only
- **Version**: SemVer 2.17.1
- **Compiler**: cyrius >= 6.7.24 (pinned in `cyrius.cyml` `[package].cyrius`)

## Consumers

bhava (emotion/personality — post-v2.0 archetype overlay), joshua (NPC divine archetypes), kiran (game entities), hadara (archetype-to-culture context — ready for integration), sankhya (ancient sciences — the one consumer that depends on avatara today, through `dist/avatara-json.cyr`; shared IncarnateSage/Vedic bridge)

## Architecture

- `src/lib.cyr` — public API: includes all modules
- `src/main.cyr` — smoke test (6 checks: profile count, tradition count, lookup, compose, affinity, history)
- `src/types.cyr` — ArchetypeProfile layout (320 bytes), TraitWeights (15 f64), ModuleEmphasis (14 f64), enums (BreathAffinity, GrowthDirection, Element, Polarity, CosmicTier, Domain)
- `src/error.cyr` — AvataraError enum codes, validation
- `src/aspect.cyr` — role aspects: universal roles DERIVED from the trait weights, no per-archetype authoring (added 2.8.0). Like `shadow` and `overlay`, it reads off a finished profile and stores nothing
- `src/compose.cyr` — archetype composition: weighted blending of multiple profiles
- `src/history.cyr` — 41 tradition-to-history mappings (civilization, era, temporal range, notes). A test walks both directions: no mapping may name a tradition with no profiles, and every tradition carried must resolve a context
- `src/registry.cyr` — lookup by name, enumeration, query/filter API (includes history-based queries)
- `src/affinity.cyr` — affinity scoring, similarity search, cross-tradition matching, conflict detection
- `src/shadow.cyr` — shadow aspect: `shadow(profile)` (involutive inversion), `is_shadow_of(a, b)`
- `src/overlay.cyr` — archetype overlays: cross-cutting typologies DERIVED over the profile, not archetypes (no registry/history entry, `profile_count()` unaffected). Enneagram (9 types, 3 centres, wings — the types are a ring), Jungian (Hero/Shadow/Anima/Self/Trickster) and Mystic (apophatic/kataphatic/unitive/devotional/ascetic), all registered in the `OverlaySystem` enum. **Mystic is the worked example of the rule**: it was a `tradition` string over 17 figures until 2.14.6, was rekeyed to Christian/Sufi/Jewish, and came back here — deriving over all 503 profiles instead of labelling 17. Overlays are **plural readings, not definitions**: several may sit over the same figure and disagree, and a new system is added without touching any archetype. `jungian_shadow_form(p)` is the composition point with `shadow.cyr`: the SHADOW overlay scores what p expresses, `shadow(p)` constructs a different archetype
- `src/kabbalah.cyr` — Tree of Life: 10 Sephiroth
- `src/tarot.cyr` — 22 Tarot Major Arcana as the 22 Tree-of-Life paths (bridges `kabbalah`): each trump carries its Hebrew letter, path number (11–32), and the two Sephiroth its path connects (`tarot_path`, `tarot_path_upper/lower`, `tarot_for_path`, `tarot_connects`); Golden Dawn attribution, VIII=Strength/XI=Justice
- `src/iching.cyr` — 64 I Ching hexagrams (King Wen sequence) over the eight trigrams (bagua): each hexagram carries its number, six lines, and two constituent trigrams (`iching_code` packs lower*8+upper; `iching_lower/upper/line/number/yang_count`, `iching_for_trigrams`, `trigram_name/image/attribute/family/element`). Element derives from the upper trigram, polarity from the yang-line balance; all 64 trigram pairings occur exactly once (bijection, test-pinned)
- `src/angelic.cyr` — 9 angelic orders, 7 archangels
- `src/hindu.cyr` — Trimurti, 11 Devas, 10 Avatars of Vishnu
- `src/olympian.cyr` — 15 Greek deities (12 Olympians + Hades, Hestia, Persephone)
- `src/norse.cyr` — 13 Aesir/Vanir gods
- `src/egyptian.cyr` — 16 principal deities
- `src/buddhist.cyr` — 7 Bodhisattvas, 5 Dhyani Buddhas
- `src/mesopotamian.cyr` — 14 Sumerian/Babylonian deities
- `src/celtic.cyr` — 17 Tuatha De Danann, Insular & Continental Celtic deities (incl. the Gaulish Cernunnos & Epona and the healers Miach & Airmed)
- `src/shinto.cyr` — 15 Japanese Kami
- `src/aztec.cyr` — 14 Aztec (Mexica) deities
- `src/maya.cyr` — 12 Maya deities
- `src/yoruba.cyr` — 14 Yoruba/Ifa Orishas
- `src/zoroastrian.cyr` — 7 Amesha Spentas, 7 Zoroastrian beings
- `src/taoist.cyr` — 8 Immortals, 8 celestial deities
- `src/polynesian.cyr` — 7 Hawaiian akua + 5 Māori atua, carried under their own peoples' tradition strings (`Hawaiian`, `Māori`), not one ocean-wide label; the four cognate pairs (Kāne/Tāne, Kū/Tū, Lono/Rongo, Kanaloa/Tangaroa) are one inherited figure as two peoples tell him, and only the split lets `cross_tradition_match()` say so. `traditions_for_civilization("Polynesia")` gathers both
- `src/slavic.cyr` — 11 pre-Christian Slavic deities (Marzanna and Morana were one goddess carried twice until 2.14.5)
- `src/jain.cyr` — 24 Tirthankaras
- `src/sikh.cyr` — 10 Sikh Gurus
- `src/finnish.cyr` — 13 Kalevala and Finnish figures + Madderakka, who carries the tradition `Sami` (her people) rather than `Finnish` (a nation-state)
- `src/vodou.cyr` — 14 Vodou Lwa (Rada, Petwo, Ghede)
- `src/solar.cyr` — 4 intercalary archetypes: the days upon the year (Wayeb, Nemontemi, Epagomenai) + the leap quarter (Bissextus) — avatara's landing at the solar year (365 + ¼)
- `src/canaanite.cyr` — 4 Canaanite/Ugaritic deities (El, Baal, Asherah, Anat)
- `src/etruscan.cyr` — 4 Etruscan deities (Tinia, Uni, Menrva, Voltumna)
- `src/incarnate.cyr` — 56 incarnate divine figures carrying eleven tradition strings (Hindu 13, Buddhist 10, Christian 9, Vedic 7, Sufi 6, Taoist 5, Jewish 2, and four North American figures re-attributed in 2.12.0 to Lakota / Haudenosaunee / Comanche / Northern Paiute). Both pan-labels are retired: "Indigenous" at 2.12.0 and "Mystic" at 2.14.6; the `incarnate_mystic_*` / `incarnate_indigenous_*` prefixes survive as function names only, renamed at 3.0.0. **Four figures are living people** and carry third-person text rather than a second-person script — a rule, not an exemption
- `src/inuit.cyr` — 10 Inuit spirits and powers (Sedna, Nanuq, Sila, the animal-masters)
- `src/lakota.cyr` — 10 Lakota wakan powers (Wakan Tanka, Inyan, Skan, Wakinyan, Iktomi)
- `src/haudenosaunee.cyr` — 6 Six Nations figures (Sky Woman, the twins, Three Sisters, Great Turtle)
- `src/anishinaabe.cyr` — 5 Anishinaabe manidoog + the 7 Grandfather Teachings (Nizhwaaswi Gagiikwewin), carried by their Ojibwe names as cosmic-tier principles; the wiindigoo is deliberately not carried — see module header
- `src/aboriginal.cyr` — 4 figures of three Aboriginal Australian peoples, carried under their own peoples' tradition strings (Kunwinjku, Kulin, Gunaikurnai), not a continent-wide label; `traditions_for_civilization("Aboriginal Australia")` gathers them. Restricted Dreaming material deliberately excluded, and the v2.14.0 survey's six refusals are recorded with their reasons (see module header). Per-figure provenance, verbatim reuse terms and consent status live in `docs/development/sourcing-register.md`
- `src/logging.cyr` — sakshi logging init
- `src/json.cyr` — ArchetypeProfile JSON in the Rust 1.0.1 serde shape plus `domain` last (ADR-011): `profile_to_json(p)` / `profile_to_json_into(sb, p)`, `profile_from_json(node)` (a bayan value-tree node) and `profile_from_json_text(buf, len)`, returning `Ok(profile)` / `Err(Str msg)` in serde's wording. **Not in `src/lib.cyr` or `dist/avatara.cyr`** — only in `[lib.json]` → `dist/avatara-json.cyr`, the one bundle that calls bayan. Private names are `_avj_*` / `AVJ_*` (varna's json.cyr owns `_json_*`)
- `tests/avatara.tcyr` — integration test suite (368 assertions)
- `tests/json.tcyr` — JSON suite (176 assertions): all 503 profiles round-trip byte-identical, every variant name, every Err message (checked against serde_json 1.0 on the Rust types), integers past i64, `-0` and f64 overflow
- `tests/kept_scope.tcyr` / `tests/kept_reset.tcyr` — 134 and 132 assertions over `tests/kept_state.cyr`: every `all_*()` collection and the history mappings stay whole after the memory of their first use is taken back, by the end of an `alloc_push()` scope and by `alloc_reset()`, and once more after a caller has pushed onto each of them
- `tests/oom.tcyr` — 25 assertions: every allocation is refused in turn, each in a child process, which has to end in avatara's abort (134), the stdlib's (1), or an `Err` from the JSON reader
- `tests/avatara.bcyr` — benchmarks (65; tier 8 is JSON)
- `programs/traditions.cyr` — example: explore archetypes
- `programs/compose.cyr` — example: blend traditions

## Type System

All values are i64. f64 trait/emphasis weights stored as IEEE 754 bit patterns. Use f64_* builtins for arithmetic and comparison.

- `ArchetypeProfile` — a native `#derive(accessors)` `struct Profile` (`src/types.cyr`), 40 i64 fields = 320 bytes (incl. `domain` at offset 312). The compiler-generated `Profile_<field>(p)` / `Profile_set_<field>(p, v)` are canonical; constructors set fields via `Profile_set_*`. The `prof_*` accessors are thin consumer-facing shims that delegate to `Profile_*`. The `ProfLayout` offset enum is retained for the loop-based code (compose/affinity/error iterate offset ranges) and the layout-assertion test.
- `profile_new()` — allocates with defaults (traits=0.5, emphasis=0.5, breath=LATE_EXHALE, growth=DIFFERENTIATE)
- **No allocation is taken unchecked** (CWE-690 guard; abort-on-OOM policy, see ADR-009). `xalloc(n)` (`src/types.cyr`) for profiles, structs and buffers on the ordinary heap, not raw `alloc`; `_av_vec_new()` for a vec there, not raw `vec_new()`; the `_av_keep_*` functions below for what a global keeps. Each aborts on OOM with status 134.
- **What a global keeps between calls goes through `_av_keep_profiles` / `_av_keep_vec` / `_av_keep_alloc` (`src/types.cyr`)**, which put it on the freelist heap. `alloc_reset()` takes the ordinary heap back, and `alloc_push()` (cyrius 6.7.19) routes avatara's allocations into a scope the caller reuses, so a pointer kept from either dangles. Every `all_*()` collection did until 2.17.1. `_av_keep_vec` keeps the vec's spare room too: a consumer can push onto a shared collection, and `vec_push()` moves a full one onto the consumer's heap or scope. `vec_push_a(fl_allocator(), v, p)` does not.
- **All reads of a profile string go through `safe_strlen` / `safe_streq` (`src/types.cyr`), never raw `strlen`/`streq`** — a mandatory convention, like `xalloc`. `profile_new()` leaves all five string fields NULL and `validate_profile()` checks field ranges rather than string presence, so a profile the validator returns `Ok` for can carry NULL strings. Seven public functions segfaulted on exactly that until 2.14.3 (CWE-476). `safe_streq(0, 0)` is deliberately **false**: two profiles with unset names are not the same archetype. Only string literals may call the raw primitives.
- Each tradition module: entity functions (e.g. `kabbalah_kether()`) + lazy-init `all_*()` collection + `*_count()`
- Registry: `all_profiles()`, `by_tradition()`, `query_*()` filters; `lookup(name)` / `lookup_in(tradition, name)` return `Result` (`Ok(profile)` / `Err(ERR_UNKNOWN_ARCHETYPE)`); `find_and_validate(name)` chains lookup + validate via `?`
- Compose: `compose(weighted_vec)` — weighted blending; returns `Result` (`Ok(profile)` / `Err(ERR_INVALID_PARAMETER)`)
- Errors: `Result<T, E>` from `lib/result.cyr` (`is_ok` / `is_err_result` / `result_unwrap` / `err_code_of`); `validate_profile(p)` returns `Result`. **Its contract is field RANGES, not string presence** — `validate_profile(profile_new())` is `Ok` by design, because `profile_new()` is a build-then-populate constructor; NaN is rejected explicitly since ordered comparison against NaN is always false. `AvataraError` codes are the `Err` payload. Internal range predicates (`require_unit_range`/`require_all_unit_range`) stay bare-int (loop-hot)
- History: `context_for_tradition()`, `traditions_for_civilization()`, `traditions_active_at()`, `traditions_for_era()`
- Affinity: `affinity()`, `similar_to()`, `cross_tradition_match()`, `cross_tradition_matches()`, `detect_conflicts()`, `is_incompatible()`. `similar_to(src, k)` uses bounded top-k selection (O(N·k)) — do not reintroduce a full sort before trimming; `k <= 0` still means "all, sorted"
- Shadow: `shadow(profile)` — inverted form (traits→1−v, breath/growth/polarity mirrored, element/tier kept); involutive; `is_shadow_of(a, b)`
- Domain: every archetype has a `Domain` (primary sphere, offset 312); `prof_domain(p)`, `query_domain(domain)`, `query_count_domain(domain)`
- Equality: `profile_eq(a, b)` (`src/types.cyr`, both bundles) — every field; strings by content (NULL equals only NULL, never `""`), enums by value, f64 **by bit pattern**; a NULL profile equals nothing
- JSON: a new Profile field must be added to `src/json.cyr` (key table, `profile_to_json_into`, `_avj_read_top`) or the round-trip test fails; a new enum variant needs its wire name in that file's exhaustive `match` (compile error otherwise). Variant names, the Rust ones and avatara's Domain names, are a wire contract
- Overlays: `profile_enneagram_type/wing/centre/score(p)`, `profile_jungian_role/score(p)`, `profile_mystic_mode/score(p)`, `jungian_shadow_form(p)`. Derived, never stored; adding an overlay must not change `profile_count()`. Generic registry API — `overlay_system_count/name/by_name`, `overlay_label_count/label`, `overlay_score(s,p,i)`, `overlay_best(s,p)` — enumerates every registered system without naming one; out-of-range systems degrade (`"unknown"`/0/0.0), they do not trap

## Key Principles

- All traditions map to the same ArchetypeProfile output — composable across cultures
- Plain f64/enum outputs only — no bhava types leak into avatara
- Zero external dependencies except sakshi (logging). bayan is the one exception, and only for the opt-in JSON bundle `dist/avatara-json.cyr` (ADR-011): `dist/avatara.cyr` never calls bayan (CI greps for it), and a consumer folding the JSON bundle declares bayan itself — the stdlib monolith or `dist/bayan-json.cyr`, never both
- f64 values in 0.0-1.0 range for all traits and emphases
- Historically and theologically accurate — real traditions, real correspondences
- Respectful representation — these are living traditions for billions of people
- **Traditions and typologies are mutually exclusive.** A tradition is a people's own account of who its
  figures are and lives in `registry`/`history` with real archetypes. A typology (Enneagram, Jungian, and
  anything like them) is a modern analytic grid and may only ever exist as an **overlay** — derived over
  the profile, never instantiated as archetypes, never given a `tradition` string, never counted in
  `profile_count()`. `src/overlay.cyr` is the sanctioned form. Do not add typology types as archetypes;
  a test enforces this, walking the `OverlaySystem` registry so a system registered later is covered
  automatically. Overlays do not hardlock meaning: they are readings, plural and revisable, and new
  systems may be laid over traditions already carried — which is exactly why they derive and store nothing

## Versioning & Benchmarking

- **VERSION is the single source of truth.** `cyrius.cyml` derives its version via the `${file:VERSION}` template; CHANGELOG.md must carry a matching `## [X.Y.Z]` entry. Bump with `scripts/version-bump.sh X.Y.Z` (updates VERSION + CLAUDE.md, stubs the CHANGELOG, regenerates both dist bundles). CI gates version consistency.
- **Finish the release — it is part of the work, not an extra.** A change is done only when it is releasable: bump with `scripts/version-bump.sh X.Y.Z` (patch for fixes, minor for new public API), move the `[Unreleased]` entry under the new `## [X.Y.Z]` heading and delete the empty `### Changed` stub the script inserts, run `scripts/bench-history.sh` and write the delta against the prior release into that entry, update every "unreleased" mention (ADRs, roadmap, `SECURITY.md` supported line, `docs/doc-health.md`), regenerate and `--check` both bundles, and run the gates. Do this unasked, even if a brief from another session says not to bump. Only tagging, committing and pushing stay with the user.
- **Toolchain pin** lives only in `cyrius.cyml` `[package].cyrius` — there is no `.cyrius-toolchain` file. CI reads it dynamically and installs via the upstream `install.sh`. Bumping the cyrius version is a deliberate, separate change from the package version.
- **`cyrius.lock` is committed** (since the 6.6.20 pin, 2.15.1). `cyrius deps` writes it with one SHA-256 line for each vendored `lib/` file; a pin bump rewrites it, and the rewrite is committed alongside the pin.
- **Benchmark every release.** Run `scripts/bench-history.sh` as a standard step of each version bump — it builds `tests/avatara.bcyr`, runs the suite, and appends timings to `bench-history.csv` (keyed by date + version). Compare against the prior release's rows to discover deltas and surface potential regressions before tagging; call out any meaningful slowdown in the CHANGELOG. CI also runs the benchmark suite to catch build/perf breakage on every push.
- **`dist/avatara.cyr`** and **`dist/avatara-json.cyr`** are the committed consumer bundles (`[lib]` and `[lib.json]`). Regenerate both with **`cyrius distlib --all --no-default-features`** whenever `src/` changes; check with `cyrius distlib --check --no-default-features`. The flag matters: with the optional bayan dep in scope, distlib's compile-verify under-reports the `.deps` sidecars (ADR-011), and a plain `--check` reports STALE. `[lib.json]` repeats `[lib]`'s module list plus `src/json.cyr` — a new module goes in both. CI fails if `dist/` is stale, if `dist/avatara.cyr` names a `bayan_` symbol, or if the JSON bundle leaves a non-bayan name undefined

## DO NOT

- **Do not commit or push** — the user handles all git operations
- **NEVER use `gh` CLI** — use `curl` to GitHub API only
- Do not invent theological associations — use established correspondences from scholarly sources
- Do not trivialize or mock any tradition
- Do not mix traditions without clear compositional semantics
