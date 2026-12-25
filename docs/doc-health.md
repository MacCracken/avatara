# Documentation Health

A living ledger of avatara's docs and their currency. Refresh cadence is
**opportunistic** — a doc is touched when related work touches it, not on a
timer. Modeled on cyrius/vidya `doc-health.md`.

Buckets: ✅ Fresh · 🟡 Stale (needs a pass) · 🔵 Dated artifact (frozen on purpose) · ❓ Open question

_Last swept: 2026-08-31 (v2.14.8 — full claim-by-claim verification by execution, five independent
passes; supersedes the 2026-07-22 / v2.14.0 sweep)._

_Released: 2026-12-24 as v2.17.1 (cyrius 6.7.18 → 6.7.24, bayan 1.11.1 → 1.11.7, three repairs). Not a sweep.
The ground-truth block below was re-executed in full, and the rows this release touched carry its date._

_Released: 2026-11-20 as v2.17.0 (ADR-011 JSON codec, first touched 2026-11-19). Not a sweep. Version is now **2.17.0**; otherwise the ground-truth block below stands at the 2.16.1 restamp. The rows this change touched carry this date. New counts: **146** JSON assertions (`tests/json.tcyr`) and **65** benchmarks._

_Restamped: 2026-11-04 (v2.16.1 — toolchain bump 6.7.9 → 6.7.18, not a sweep; v2.15.1 and v2.16.0 were restamped the same day). The ground-truth block
was re-executed in full. Only the rows the bump touched were re-verified, and they carry this date;
rows dated 2026-09-24 stand at the 2.15.0 restamp, and rows dated 2026-08-31 at the full sweep._

Ground truth, every value executed rather than read (re-executed at 2.17.1): **503 archetypes, 41
traditions, 32 tradition modules**; **41 history mappings**; version **2.17.1**; cyrius pin **6.7.24**;
**368** integration, **176** JSON, **134 + 132** kept-memory and **25** refused-allocation assertions;
**65** benchmarks; **3** overlay systems; `ArchetypeProfile` = 320-byte `#derive` struct.

## Method

**Verify, do not read.** Reading a doc tells you whether it is coherent, not whether it is true. Every
count is executed against source, every code example compiled and run, every gate re-run.

Three findings worth carrying forward as method:

- **A doc that certifies other docs goes stale twice** — once on its own content and once on its
  certifications. Established at the v2.14.0 sweep and confirmed again here: this ledger was the single
  most stale document in the repository, and it was the one asserting everything else was fresh.
- **Executable claims must be executed.** The README's Quick Start tells consumers to
  `include "avatara/dist/avatara.cyr"`. That claim is *only* testable from outside the repository —
  compiling from the repo root passes either way. This sweep built a consumer harness in a separate
  directory and confirmed it, along with every commented expected output in every example.
- **A dated stamp is not a licence to be wrong.** The previous sweep's ground-truth block was defended
  once as a correctly-scoped point-in-time record. That defence failed here: the file's own body had
  since gained rows dated 2026-08-30 and 2026-08-31, so the "last swept 2026-07-22" stamp was
  contradicted by its own contents. A ledger that is partially updated is not dated — it is wrong.

## Structural docs

| Doc | Last touched | Status | Notes |
|-----|--------------|--------|-------|
| `README.md` | 2026-12-24 | ✅ Fresh | **2.17.1:** compiler 6.7.24; the test command names all five suites; agnosai is out of the consumer list and sankhya is in it. All four examples were compiled from outside the repo against the new bundles, the JSON one with bayan as the monolith and as the thin profile, and the values their comments state were asserted. One was wrong and is corrected: `similar_to(p, 0)` returns every *other* profile. **ADR-011 (2.17.0):** New `## JSON` section. Its example was compiled from outside the repo against `dist/avatara-json.cyr` (bayan monolith in scope), and every commented value was asserted. 503/41, compiler 6.7.18. **2.16.1 and 2.16.0 restamps:** all three examples re-compiled from outside the repo against `dist/avatara.cyr` under 6.7.18 (and 6.7.9 before it), every commented value re-checked by assertion; no change needed. **2.15.1 restamp:** the same, under 6.6.20, against the bundle that first opened with a requires block. **2.15.0 restamp:** the Quick Start had not compiled since 2.14.9. Its single-value `result_unwrap(kr)` predates the 6.6.2 `Result` value form. It is fixed, and all three examples were re-compiled verbatim from outside the repo under 6.6.6, with every commented value matching. The rest of this row is the 2026-08-31 sweep: **every code example compiled and run from a directory that is not the repo root**, against `dist/avatara.cyr`, and every commented output matched — including `detect_conflicts` returning exactly 2 (humor's delta is exactly 0.4 and the predicate is strictly greater). Tradition table diffed row by row against `by_tradition()` output; the Entities column sums to exactly 503, and the module-vs-tradition differences are all accounted for by the `incarnate` row. Fixed this sweep: Derived Layers named two overlay systems where there are three, `similar_to` was shown as if it returned profiles rather than sim entries, the Māori row named "Tūmatauenga" which the registry does not carry, Domain was missing from the Design list, and the "maps 1:1 to bhava" claim is 14 of 15 by name. |
| `CLAUDE.md` | 2026-12-24 | ✅ Fresh | **2.17.1:** version, compiler, the two kept-memory suites and the refused-allocation suite, the rule for what a global keeps, the allocation rule (three checked forms, where it said that everything goes through `xalloc`), and the consumer list (agnosai out, sankhya no longer called planned). **ADR-011 (2.17.0):** `src/json.cyr` and `tests/json.tcyr` (146) added to Architecture; benches now 65; `profile_eq` and the JSON field rule under Type System; the bayan exception to the sakshi-only rule; both bundles regenerated with `distlib --all --no-default-features`. Version 2.17.0 (bump script, 2026-11-20), and the finish-the-release rule under Versioning & Benchmarking; compiler 6.7.18, tcyr=368 and bcyr=60 were re-executed at the 2.16.1 restamp. The 2.15.1 restamp added the committed-`cyrius.lock` bullet. The per-module counts were verified against source at the 2026-08-31 sweep, and no module has changed since. The rest of this row is that sweep. Fixed this sweep: it never mentioned `safe_strlen`/`safe_streq`, which are a mandatory convention exactly like `xalloc` and the reason seven functions stopped segfaulting at 2.14.3; `validate_profile`'s contract (ranges, not string presence) was stated only in `src/error.cyr`; the overlay bullet omitted `profile_mystic_*`. |
| `CHANGELOG.md` | 2026-12-24 | ✅ Fresh | **2.17.1:** entry added; `[Unreleased]` is empty. **ADR-011 (2.17.0):** The 2.17.0 entry carries the JSON codec and its release bench gate; `[Unreleased]` is empty. Entries 2.14.0–2.17.0. Each through 2.14.9 matches a git tag; 2.15.0–2.17.0 are untagged until release. The rest of this row is the 2026-08-31 sweep: supersession markers now applied consistently wherever a later release overturned an earlier claim — the 2.14.0 GLaWAC bullet (superseded 2.14.5) and the 2.14.5 TLaWC bullet (superseded 2.14.7). Corrected "four living religions" to three. |
| `CONTRIBUTING.md` | 2026-12-24 | ✅ Fresh | **2.17.1:** the test gate names five suites, the allocation rules cover vecs and what a global keeps, the tradition checklist names `tests/kept_state.cyr`, and the installer is downloaded before it runs. The outputs quoted for `cyrius audit`, `fmt --check` and `vet` were run again and corrected: every file is canonically formatted now, and vet reports 42 deps with none missing. **ADR-011 (2.17.0):** Gates gained `tests/json.tcyr` and `distlib --check --no-default-features`; "No serialization" is replaced by the one-serializer rule; step 3 of the tradition checklist now names `[lib.json]`. **2.15.1 restamp:** the Dependencies gate row now names `cyrius.lock` and `cyrius deps --verify`; nothing else re-verified. The rest of this row is the 2026-08-31 sweep. Ported from Rust and now verified **by running every command it gives a contributor**. Fixed this sweep: the gate table omitted ci.yml's toolchain-pin step while claiming to be exactly what CI enforces; the `cyrius vet` output did not reproduce (the one "missing" dep is the root file itself); the lint count was 1570, now ~1580; and "every enum carries a trailing `_COUNT` sentinel" was false — 15 of 67 have none, including all six public classification enums. |
| `SECURITY.md` | 2026-12-24 | ✅ Fresh | **2.17.1:** the allocation paragraph names each checked form, where it said that everything goes through `xalloc`, and says what a refused `vec_new()` did up to 2.17.0; a second paragraph says where kept collections lie, what went wrong with them, and how a program pushes onto one; the JSON paragraph says which numbers are refused. The supported line stays 2.17.x. **ADR-011 (2.17.0):** Scope names JSON input as the one deserialization surface, with the bayan exception and both bundles. Supported-versions table moved to 2.17.x at 2.17.0 (2.16.x at the 2.16.0 restamp, 2.15.x at 2.15.0). The rest of this row is the 2026-08-31 sweep. Fixed this sweep: the `xalloc` guarantee overclaimed — it covers avatara's own allocations, not the vendored stdlib's — and the NULL-string class fixed at 2.14.3 was undocumented. |
| `CODE_OF_CONDUCT.md` | — | ✅ Fresh | Carries no version, count or API content. Stated as a finding of this sweep, not as an exemption: the previous ledger's "nothing here can go stale" phrasing was applied to `CONTRIBUTING.md` and was false. |
| `cyrius.cyml` | 2026-12-24 | ✅ Fresh | **2.17.1:** pin 6.7.24, bayan 1.11.7, and `freelist` added to `[deps] stdlib`, which has 17 leaves now. `cyrius deps` vendors 40 files, 39 of them byte-equal to the 6.7.24 snapshot and the last bayan's own (`--verify`: 40 verified, 0 failed). The size comparison between the two forms of bayan was measured again. **ADR-011 (2.17.0):** `[lib.json]`, an optional `[deps.bayan]` (dist/bayan-json.cyr, 1.11.1) and `[features] default = ["bayan"]`. Pin 6.7.18 (the latest release); `cyrius deps` resolves all 16 `[deps] stdlib` leaves against that snapshot into a 34-file closure, every file byte-equal to the snapshot and locked in `cyrius.lock` (`--verify`: 34 verified, 0 failed). The closure's file set has not changed since 6.6.20. Re-checked at the 2.15.0 restamp: `[lib]` verified in both directions and in order against `src/*.cyr` — 43 entries, no ghost, no omission, `main.cyr` correctly excluded as the build entry. |
| `src/lib.cyr` header | 2026-12-24 | ✅ Fresh | **2.17.1:** eleven tradition strings in `incarnate`, not nine, and the 7 Grandfather Teachings beside the 5 manidoog. `src/registry.cyr`'s header and section comments were corrected in the same pass (503 archetypes, not ~206). **Tracked here because it ships.** `cyrius.cyml` bundles it as the last module of `dist/avatara.cyr`, so it is API documentation consumers read. It stated 497/34 until 2.14.3 and omitted ten modules. Now 503/41 with a complete module list, checked against the file's own `include` lines. |
| `src/main.cyr` header | 2026-08-31 | ✅ Fresh | Same class, same fix: it read "34 traditions, 497 archetypes" while the binary it builds printed 503/41 three lines later. Stale since at least 2.11.0 and missed by the 2.14.3 pass, which corrected `lib.cyr` only. |

## Development

| Doc | Last touched | Status | Notes |
|-----|--------------|--------|-------|
| `docs/development/roadmap.md` | 2026-12-24 | ✅ Fresh | **2.17.1:** the "Small corrections to make" section was done and removed; one backlog item added (duplicate keys and number text in the JSON codec). **ADR-011 (2.17.0):** The sankhya consumer row now names the JSON codec. Rewritten forward-facing only. Removed: "v2.14.0 was the last planned minor" (seven releases stale), the Aboriginal historical narrative, the six-body table duplicating the sourcing register, and **both version-pinned consumer notes** — one of which had already rotted, stating `all_traditions()` = 39 when 2.14.6 made it 41. Consumer notes now live only in the CHANGELOG, where they cannot drift. |
| `docs/development/sourcing-register.md` | 2026-08-31 | ✅ Fresh | **New at 2.14.7.** Per-figure provenance, verbatim reuse terms and consent status for the four shipped Aboriginal figures and the six refused, plus the request-for-information plan. Makes visible what prose hid: no shipped figure rests on anything resembling a licence, and the module refuses to *add* under terms it continues to *ship* under. 38 figures in the other four high-protocol modules remain unentered. |
| `docs/development/state.md` | — | ❓ Open | Not split out; volatile state lives in CLAUDE.md + roadmap. Adopt vidya's `state.md` split only if CLAUDE.md churn warrants. |

## Architecture

| Doc | Last touched | Status | Notes |
|-----|--------------|--------|-------|
| `docs/architecture/overview.md` | 2026-12-24 | ✅ Fresh | **2.17.1:** agnosai is out of the consumer box, data-flow step 3 says where kept collections lie and how to push onto one, and the last line of the type system names the checked functions that make a collection, where it still named `vec_new()`. **ADR-011 (2.17.0):** Data-flow step 10 (JSON) added. Worst-drifted doc at the previous sweep, and again at this one — the pattern is that diagrams are edited less often than prose. Fixed: the history box read 37 maps (actual 41), the `incarnate` breakdown silently omitted Hindu (13) and Vedic (7), i.e. 20 of 56 figures including the largest group, and the derived-layers line named two overlay systems where there are three. |
| `docs/architecture/adr/001–009` | 2026-12-24 | ✅ Fresh | **2.17.1:** ADR-009 gained a note on what the library keeps between calls and on the unchecked `vec_new()` calls that its count of 9 sites left out. **ADR-011 (2.17.0):** ADR-006 gained a partial-supersession note pointing at ADR-011. Point-in-time records, **not** rewritten when superseded — but checked for decisions the code has since contradicted with no note. ADR-004 point 3 (the Buddha marked as a Vaishnava claim) became simply **true** at 2.14.4 and needs no note; point 7 gained an extension note for the 2.14.6 living-persons rule; ADR-002's "every enum carries a `_COUNT` sentinel" was never true of the classification enums the ADR is about and now carries a correction. |
| `docs/architecture/adr/010` | 2026-08-31 | ✅ Fresh | Named-nation representation, heavily exercised across 2.14.5–2.14.7. Two scope notes added rather than changes: rule 8 is a research standard, not a ship gate — all 42 high-protocol figures ship with consent `never-asked` — and rule 9's "modules say so in their headers" is currently true of two modules, not six. |
| `docs/architecture/adr/011` | 2026-12-24 | ✅ Fresh | **2.17.1:** an amendment lists what bayan 1.11.7 changed in how numbers read, checked again against serde_json, and counts where serde_json does not read the nearest f64 and avatara does. The JSON profile codec. New, and verified by execution: serde_json 1.0 on the Rust 1.0.1 types re-encodes all 503 avatara documents byte-identical (less `domain`), and 54 of 74 malformed and edge cases match serde apart from the position suffix; each of the other 20 is accounted for in the ADR. The distlib sidecar and `[lib.json]`-drift claims were re-run in a scratch copy. |

## Benchmarks

| Doc | Last touched | Status | Notes |
|-----|--------------|--------|-------|
| `bench-history.csv` | 2026-12-24 | ✅ Fresh | **2.17.1:** 65 rows recorded 2026-12-25 at load 3 on 16 threads, the first of the 20 alternating rounds whose least is the table in CHANGELOG 2.17.1, which also says how the released build differs from the one measured. 2.17.0 read 4 to 20 % above its own recorded rows in that first round, so the table is the better comparison. **ADR-011 (2.17.0):** The 2.17.0 set (65 rows, with tier 8 JSON) was recorded 2026-11-20 at load 0.35; the provisional 2026-11-19 set labelled 2.16.1 was deleted. Its 60 shared rows are −7.0 % against 2.16.1, recorded at load ~6.4: host, not code (CHANGELOG 2.17.0). Rows for 2.4.0–2.17.0, one set per version, 60 from 2.13.0 onward and 65 from 2.17.0. The 2.15.1 rows were recorded at load 4.6, the 2.16.0 rows at 1.9 and the 2.16.1 rows at ~6.4, on 16 threads. The release comparisons are the interleaved A/Bs in CHANGELOG 2.15.1 (suite flat, `similar_to_5` +8 % unattributed, `query_courage_0.9` −25 %, both re-confirmed on a quiet host at 2.16.0) and 2.16.0 (flat, every µs row within ±1.5 %), and 2.16.1 (suite +1.9 %; `traditions_for_era` +24 %, split by a compiler-held-fixed control to the 6.7.18 stdlib, its identical twin flat — the 2.14.2 layout artifact swinging back). ⚠ **The 2.15.0 rows were recorded on a loaded host** (load average ~13 on 16 threads). The µs-scale rows read 1.9–2.7× their 2.14.8 values, and the suite total 2.3×. An interleaved A/B against a 6.6.2 control binary, measured in the same window, puts the release flat. Do not compare those rows until they are re-recorded (CHANGELOG 2.15.0). **Label renames break per-benchmark continuity and are recorded rather than hidden:** `aboriginal/all_5`→`all_4` (2.14.0), `celtic/all_15`→`all_17` and `incarnate/all_51`→`all_56` (2.14.7), `slavic/all_12`→`all_11` (2.14.8, after the Morana merge). Old series end, new ones begin; nothing is rewritten. 2.14.1 and 2.14.9 recorded no rows at all. **Method, established 2.14.2 and refined since:** the script records ONE sample per benchmark per release, so ns-scale rows are noise — compare the µs-scale rows and the suite total. It has now separated three cases: real regression (`by_tradition` +4% from the safe_streq hardening), noise (`query_courage_0.9` moving as far but inside its spread), and **workload growth** (`history/context_all_traditions` +11.3%, where the benchmark is O(traditions × mappings) and both went 39→41, predicting +10.5%). |
| `benchmarks-rust-v-cyrius.md` | 2026-04-12 | 🔵 Dated artifact | Frozen Rust v1.1.0 vs Cyrius v2.0.1 comparison; references cc3 3.7.0 — intentionally historical. |

## Forward commitments

- **Verify, do not read.** The next sweep should re-run these checks rather than trusting these ✅s.
  Every finding above was invisible to a careful read of the prose.
- **Compile the README from outside the repo.** The Quick Start's consumer include is not testable
  any other way.
- Benchmarks are mandatory per release (build + run + exit 0 + record).
- `cyrius audit` is **not** a usable gate for this project — it counts the ~1460 cosmetic line-length
  warnings the real gate filters out, and it reports undocumented public functions against a standard
  this project does not adopt. Its fmt, test and bench stages do pass.
  The real gates are `cyrius deps`, the CI lint loop, `cyrius test`, the bench build+run, the
  dist-staleness check, and the version and toolchain-pin consistency steps.
- **Enter the remaining 38 figures in the sourcing register** — `inuit`, `lakota`, `haudenosaunee`,
  `anishinaabe`. Their sources were checked at v2.14.5 and found sound; it was never written down, so
  each pass re-derives it. This needs no community engagement and is the one blocked item desk work
  can close.
