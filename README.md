# avatara

> **Avatara** (Sanskrit: अवतार — descent of the divine, manifestation of archetypes)

**Divine archetype engine** — theological and mythological personality mapping across traditions. Part of the [AGNOS](https://github.com/MacCracken) ecosystem.

[![License: GPL-3.0-only](https://img.shields.io/badge/license-GPL--3.0--only-blue.svg)](LICENSE)

## What It Does

Maps divine and mythological beings across world traditions to composable personality configurations. Not religion simulation — psychometric archetype mapping backed by trait math. Each entity produces an `ArchetypeProfile` (320 bytes) with trait weights, module emphasis, breath phase affinity, growth direction, and primary domain.

**503 archetypes across 41 traditions** (incl. the solar-year intercalary set, the 22 Tarot Major Arcana, the 64 I Ching hexagrams, and named-nation Inuit, Lakota, Haudenosaunee, Anishinaabe, Kunwinjku, Kulin, Gunaikurnai, Hawaiian, Māori and Sami traditions). Written in Cyrius, compiled by the Cyrius compiler 6.7.24+.

## Traditions

Names in the table are the strings `lookup()` takes. Several Hawaiian and Māori names are carried
without their macrons (`Kane`, `Ku`, `Maui`, `Tane`, `Tu`, `Papatuanuku`); ADR-004 point 2 asks for
proper diacritics and renaming is breaking, so it is banked for 3.0.0.

Tradition and module are not one-to-one: `incarnate` spans eleven traditions, `polynesian` carries
Hawaiian and Māori, `finnish` carries Finnish and Sami, and `aboriginal` carries
three peoples. The `tradition` field is what `by_tradition()` and `cross_tradition_match()` key on.

| Tradition | Module | Entities |
|-----------|--------|----------|
| **Kabbalah** | `kabbalah` | 10 Sephiroth (Kether through Malkuth) |
| **Angelic** | `angelic` | 7 Archangels, 9 Angelic Orders |
| **Hindu** | `hindu` | Trimurti (3), Devas (11), Avatars of Vishnu (10) |
| **Greek** | `olympian` | 15 deities (12 Olympians + Hades, Hestia, Persephone) |
| **Norse** | `norse` | 13 Aesir/Vanir gods |
| **Egyptian** | `egyptian` | 16 principal deities |
| **Buddhist** | `buddhist` | 7 Bodhisattvas, 5 Dhyani Buddhas |
| **Mesopotamian** | `mesopotamian` | 14 Sumerian/Babylonian deities |
| **Celtic** | `celtic` | 17 Tuatha De Danann, Insular & Continental Celtic deities |
| **Shinto** | `shinto` | 15 Japanese Kami |
| **Aztec** | `aztec` | 14 Aztec (Mexica) deities |
| **Maya** | `maya` | 12 Maya deities |
| **Yoruba** | `yoruba` | 14 Orishas |
| **Zoroastrian** | `zoroastrian` | 7 Amesha Spentas, 7 Zoroastrian beings |
| **Taoist** | `taoist` | 8 Immortals, 8 celestial deities |
| **Hawaiian** | `polynesian` | Kane, Ku, Lono, Kanaloa, Pele, Maui, Hina |
| **Māori** | `polynesian` | Tangaroa, Tane, Tu, Rongo, Papatuanuku |
| **Slavic** | `slavic` | 11 pre-Christian Slavic deities |
| **Jain** | `jain` | 24 Tirthankaras |
| **Sikh** | `sikh` | 10 Sikh Gurus |
| **Finnish** | `finnish` | 13 Kalevala and Finnish figures |
| **Sami** | `finnish` | Madderakka, the Sami earth mother |
| **Vodou** | `vodou` | 14 Lwa (Rada, Petwo, Ghede) |
| **Christian / Sufi / Jewish / Vedic** *(+ Hindu, Buddhist, Taoist above)* | `incarnate` | 56 incarnate masters. `incarnate` is a module, not a tradition — its figures carry Hindu (13), Buddhist (10), Christian (9), Vedic (7), Sufi (6), Taoist (5), Jewish (2), and four who carry their own nations (Lakota, Haudenosaunee, Comanche, Northern Paiute). The `Mystic` string was retired at 2.14.6 and returns as an **overlay** |
| **Solar** | `solar` | 4 intercalary archetypes (the days upon the year + the leap quarter) |
| **Canaanite** | `canaanite` | 4 Ugaritic deities (El, Baal, Asherah, Anat) |
| **Etruscan** | `etruscan` | 4 Etruscan deities (Tinia, Uni, Menrva, Voltumna) |
| **Tarot** | `tarot` | 22 Major Arcana as the Tree-of-Life paths (bridges Kabbalah) |
| **I Ching** | `iching` | 64 hexagrams (King Wen sequence) over the eight trigrams |
| **Inuit** | `inuit` | 10 Arctic spirits and animal-masters |
| **Lakota** | `lakota` | 10 wakan powers |
| **Haudenosaunee** | `haudenosaunee` | 6 figures of the Six Nations creation account |
| **Anishinaabe** | `anishinaabe` | 5 manidoog + the 7 Grandfather Teachings |
| **Kunwinjku** | `aboriginal` | Ngalyod, of western Arnhem Land |
| **Kulin** | `aboriginal` | Bunjil and Waa, of central Victoria |
| **Gunaikurnai** | `aboriginal` | Tidilick, of Gippsland |

## Quick Start

```cyrius
# dist/avatara.cyr is the committed consumer bundle — include that, not src/.
# (src/lib.cyr resolves its own includes relative to the repo root, so it only
# builds from inside avatara itself.)
include "avatara/dist/avatara.cyr"

alloc_init();

# Single archetype
var tip = kabbalah_tiphareth();
# prof_warmth(tip) = 0.8, prof_confidence(tip) = 0.8

# Lookup by name — returns Result (Ok(profile) / Err(ERR_UNKNOWN_ARCHETYPE)).
# A Result is a (tag, payload) value pair: bind both halves, then unwrap both.
# `var kr = lookup(...)` would keep the tag and drop the profile.
var kt, kv = lookup("Krishna");
var krishna = result_unwrap(kt, kv);   # or: if (is_err_result(kt) == 1) { ... }
# prof_tradition(krishna) = "Hindu"

# Query by trait
var brave = query_min_trait(PROF_COURAGE, 0.9);
# vec of all entities with courage >= 0.9

# Compose across traditions — also returns Result
var w = vec_new();
vec_push(w, weighted_new(tip, 1.0));
vec_push(w, weighted_new(krishna, 0.8));
var ct, cv = compose(w);
var blended = result_unwrap(ct, cv);

# Historical context
var ctx = context_for_tradition("Hindu");
# ctx_primary(ctx) = "Indus Valley", ctx_start(ctx) = -1500
```

## Design

All traditions map to the same `ArchetypeProfile` output:

- **TraitWeights** — 15 personality dimensions (0.0-1.0), aligned with bhava's `PersonalityProfile` (14 of the 15 share a name; avatara's `courage` is bhava's `RiskTolerance`)
- **ModuleEmphasis** — which bhava modules this archetype amplifies (mood, energy, spirit, reasoning, etc.)
- **BreathAffinity** — position on the cosmic breath cycle (Unity through LateExhale through Unity)
- **GrowthDirection** — Differentiate, Integrate, Preserve, Transform, or Still
- **Element** — Fire, Water, Earth, Air, Aether, Light, Darkness, Storm, Mixed
- **Polarity** — Masculine, Feminine, Androgynous, Transcendent
- **CosmicTier** — Supreme, Primordial, Cosmic, Greater, Lesser, Demigod, Master
- **Domain** — the archetype's primary sphere: Creation, War, Love, Death, Wisdom, Order, Chaos,
  Nature, Sky, Sea, Fire, Sun, Moon, Fate, Trickery, Healing, Prosperity, Hearth, Transcendence

Archetypes are composable across traditions. A character can carry Kabbalistic Tiphareth + Hindu Vishnu + Greek Athena — reinforcing archetypes amplify, conflicting archetypes create productive internal tension.

## Affinity & Composition

```cyrius
# How similar are two archetypes? (0.0 to 1.0)
var score = affinity(norse_thor(), olympian_ares());

# Find Thor's closest match across all other traditions
var closest = cross_tradition_match(norse_thor());
# Returns the most similar archetype from a different tradition
# (note: `match` is a reserved keyword in Cyrius and cannot name a variable)

# Top 5 most similar archetypes to any entity — a vec of *sim entries*, not
# profiles: read each with sim_profile(e) and sim_score(e). Passing k <= 0
# returns every other profile, sorted.
var top5 = similar_to(norse_thor(), 5);

# Detect conflicting traits (delta strictly > 0.4)
var conflicts = detect_conflicts(kabbalah_gevurah(), kabbalah_chesed());
# Returns 2, largest delta first: warmth (0.3 vs 0.9), patience (0.3 vs 0.8).
# Humor (0.2 vs 0.6) is exactly 0.4 and so does NOT qualify — the comparison
# is strict.
```

## Derived Layers

Two layers read *off* a profile rather than sitting beside it. Neither stores anything, neither adds
archetypes, and `profile_count()` is unchanged by either.

```cyrius
# Shadow — the inverted form. Traits become 1-v, breath/growth/polarity mirror,
# element and tier are kept. Involutive: shadow(shadow(p)) == p.
var dark_thor = shadow(norse_thor());
# prof_name(dark_thor) = "Shadow of Thor"
var yes = is_shadow_of(dark_thor, norse_thor());

# Overlays — cross-cutting typologies derived from the profile's own weights.
var etype = profile_enneagram_type(norse_thor());   # index; also _wing/_centre/_score
var role  = profile_jungian_role(norse_thor());     # Hero/Shadow/Anima/Self/Trickster
var mode  = profile_mystic_mode(norse_thor());      # apophatic/kataphatic/unitive/devotional/ascetic

# Or walk every registered system without naming one — so a system added later
# is enumerable by code written today.
for (var s = 0; s < overlay_system_count(); s += 1) {
    var best = overlay_best(s, norse_thor());
    # overlay_system_name(s), overlay_label(s, best), overlay_score(s, p, i)
}
```

An overlay is **one reading, not the reading**. Three systems are registered — the Enneagram, Jung's
set, and the mystical modes (apophatic, kataphatic, unitive, devotional, ascetic) — and all three are
modern comparative grids laid over other people's figures; none was in the room when the Dagda or
Sedna were described. Several overlays may sit over the same figure and disagree, and none of them
displaces what the tradition modules say the archetype *is*.

Mystic is the worked example of the rule. It was a `tradition` string over 17 figures until 2.14.6 —
the library breaking its own traditions-vs-typologies principle. Rekeyed to Christian, Sufi and
Jewish, it came back here: derived over all 503 profiles instead of labelling 17, which is the
cross-tradition statement the string only gestured at.

Traditions and typologies are therefore mutually exclusive, and a test enforces it: a typology may
only ever be an overlay — never a `tradition` string, never an archetype, never counted. The
Enneagram will not become a tradition with nine archetypes.

## JSON

A profile serializes to the JSON the Rust crate's serde wrote, field for field, with `"domain"`
added last ([ADR-011](docs/architecture/adr/011-json-profile-codec.md)). The codec lives in its own
bundle, so `dist/avatara.cyr` stays free of dependencies beyond sakshi. Fold `dist/avatara-json.cyr`
instead (it is a superset), and declare bayan yourself, 1.11.3 or later: either the `bayan` stdlib
module or bayan's `dist/bayan-json.cyr`, but not both.

```cyrius
include "avatara/dist/avatara-json.cyr"

alloc_init();

var s = profile_to_json(incarnate_sage_vashishtha());
# {"name":"Vashishtha","tradition":"Vedic",...,"tier":"Master",...,"domain":"Order"}

# Decode a bayan value-tree node (or text, with profile_from_json_text(buf, len)).
# Ok(profile), or Err(msg), where msg is a Str in serde's wording.
var t, p = profile_from_json(bayan_json_v_parse(s));
# profile_eq(p, incarnate_sage_vashishtha()) = 1

var et, msg = profile_from_json(bayan_json_v_parse(str_from("{\"name\":\"x\"}")));
# is_err_result(et) = 1, msg = "missing field `tradition`"
```

## Relationship to AGNOS

```
avatara (this) — divine archetype profiles (503 entities, 41 traditions)
  |
  +-> bhava — emotion/personality engine (archetype overlay)
  +-> joshua — NPC divine archetypes for games
  +-> kiran — game entities
  +-> hadara — archetype-to-culture context
  +-> sankhya — ancient sciences (the seven Saptarishi, as JSON)
```

avatara produces plain f64/enum outputs. It does not depend on bhava — bhava consumes avatara's output through a bridge module.

## Build

Requires the Cyrius compiler 6.7.24+ (pinned in `cyrius.cyml`).

```sh
# Resolve dependencies
cyrius deps

# Build and run the smoke test
cyrius build src/main.cyr build/avatara && ./build/avatara

# Run the tests
cyrius test tests/avatara.tcyr tests/json.tcyr tests/kept_scope.tcyr tests/kept_reset.tcyr tests/oom.tcyr

# Run benchmarks
cyrius build tests/avatara.bcyr build/bench && ./build/bench
```

## License

GPL-3.0-only
