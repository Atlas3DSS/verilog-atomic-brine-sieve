# Verilog Atomic Brine Sieve: Post–Ashenhurst Taxonomy, Quine–McCluskey Brine Collapse, and 118-Byte Lossless NPN-222 Bytecode

**License:** Apache-2.0 · **Scope:** Offline pre-registered falsifier (`VB-H1..VB-H6`; `PREREGISTRATION.json` SHA-256 `9a2f9b2f48a9...`; `certifies_zero_unknowns = false`).

![Verilog Atomic Brine Sieve Proof](media/verilog_atomic_brine_sieve_proof.png)

---

## 1. Headline Results (`VB-H1..VB-H6`, `6/6` Gates Pass)

Treating every Verilog control module as either an opaque primitive or a flat gate bag confuses irreducible Boolean elementals (floor) with reducible functionals carrying unreachable-state don't-cares (ceiling). Classifying switching primitives through **Post's (1941)** 5-clone lattice, **Ashenhurst–Curtis (1957/1962)** disjoint decomposition, and **Rothaus (1976)** nonlinearity separates irreducible elementals from decomposable functionals at **`100.0%` (`10/10`)**. Applying explicit **Quine–McCluskey (1952/1956)** Brine (nogood don't-care) masks collapses disguised complex functionals by **`-60.0%` mean SOP literals** with **`0` legal-state errors**. Packing all three verified zero-multiplier Atlas Verilog micro-circuits (`28 SB_LUT4` total) into canonical **NPN-222** (`Polya 1937` / `Shannon 1949`) / LUT4 VM bytecode takes **`118 bytes` raw** with **`512/512` bit-exact Python == Icarus Verilog parity** and **`6 SB_LUT4 / 22 CMOS-2 / 0 FF / 0 mul`** for the guarded Brine sieve under Yosys `0.33`.

Two failure walls bound the mechanism directly: (1) flipping **`1` single bit** in the committed Toggle-OFF LUT breaks `Toggle-OFF = 0.0` on **`120`** input vectors (`100.0%` caught by exhaustive CEC), proving lossy n-gram circuit templates must remain proposal-only while Verified Ledger commits stay strictly lossless; (2) executing Brine-collapsed logic without its 1-bit Brine membership guard silently emits active outputs on **`28/33` (`84.85%`)** forbidden states vs **`0/33`** guarded.

| Gate | Pre-Registered Claim | Measured Result | Kill Criterion / Wall | Pass |
|---|---|---|---|---|
| **`VB-H1`** | Post (1941) + Ashenhurst–Curtis (1957/1962) + Rothaus (1976) classification on 10 historical/disguised primitives | **`100.0%`** (`10/10` exact; isolates disguised `THRESH34`, `EXACT2_4`, `ROTHAUS_BENT4`) | Any misclassification | `PASS` |
| **`VB-H2`** | Quine–McCluskey Brine (don't-care) collapse on 4 disguised control functionals | **`-60.0%`** mean SOP literals (`-40.0%` to `-75.0%`), **`0`** legal-state errors | Mean `< 50.0%` or any legal error | `PASS` |
| **`VB-H3`** | Exact 4-var NPN enumeration + lossless bytecode for 3 verified zero-mul circuits + 512-vec RTL parity | **`222`** exact NPN classes over `65,536` functions (`0.049 s`); **`118 B`** lossless bytecode (`28 SB_LUT4` total); **`512/512`** Icarus==Python (`checksum=1756`); **`6 SB_LUT4 / 22 CMOS-2 / 0 FF / 0 mul`** (`0.566 s` RTL+Yosys; `Ryzen 9 5900XT`, `62.69 GiB` RAM, `99.08 MiB` peak RSS) | `NPN != 222`, `>= 256 B`, parity break, or `>0` FF/mul | `PASS` |
| **`VB-H4`** | Structured recurring hardware NPN motifs vs Shannon-random 4-var stream (`510` LUT4 gates) | Structured **`180 B`** (`64.71%` savings, `H0=2.583 b/LUT`) vs Shannon-random **`572 B`** (`-12.16%`, `H0=7.066 b/LUT`) = **`+76.87 pp`** gap | Gap `< 25 pp` | `PASS` |
| **`VB-H5`** | **Failure Wall #1:** `1`-bit corruption in committed Toggle-OFF LUT4 bytecode | **`120`** `Toggle-OFF = 0.0` violations from 1 bit flip; **`120/120` (`100.0%`)** caught by CEC | Any corruption escapes CEC | `PASS` |
| **`VB-H6`** | **Failure Wall #2:** Executing Brine-collapsed atomic functs without the 1-bit Brine guard | **`28/33` (`84.85%`)** forbidden Brine inputs silently leak active outputs vs **`0/33`** guarded | `0` unguarded leaks (trivial test) | `PASS` |

---

## 2. Historical Corpus Taxonomy (`VB-H1`)

| Primitive | Support | Min Ashenhurst `μ` | Post Properties | Classification | Historical Origin |
|---|---:|---:|---|---|---|
| `SHEFFER_NAND2` | `2` | `2` | Universal alone (`¬T0,¬T1,¬S,¬M,¬L`) | `ELEMENTAL_UNIVERSAL` | Peirce (1880), Sheffer (1913) |
| `PEIRCE_NOR2` | `2` | `2` | Universal alone (`¬T0,¬T1,¬S,¬M,¬L`) | `ELEMENTAL_UNIVERSAL` | Peirce (1880) |
| `SHANNON_MUX21` | `3` | `3` | Non-decomposable (`μ = 3`) | `ELEMENTAL_IRREDUCIBLE` | Shannon (1949) cofactor |
| `VON_NEUMANN_MAJ3` | `3` | `3` | Monotone, `μ = 3` | `ELEMENTAL_IRREDUCIBLE` | von Neumann (1956) TMR voter |
| `ROTHAUS_BENT4` | `4` | `2` | Maximally nonlinear (`|W_f| = 4` flat) | `ELEMENTAL_NONLINEAR` | Rothaus (1976) bent function |
| `DISGUISED_THRESH34` | `4` | `3` | Monotone, `μ = 3` across all 2-cuts | `ELEMENTAL_IRREDUCIBLE` | Disguised 3-of-4 threshold elemental |
| `DISGUISED_EXACT2_4` | `4` | `3` | Symmetric weight-2 (`μ = 3`) | `ELEMENTAL_IRREDUCIBLE` | Disguised symmetric elemental |
| `DECOMP_CASCADE_4` | `4` | `2` | `μ = 2` disjoint cut | `DECOMPOSABLE_FUNCTIONAL` | Ashenhurst (1957) cascade |
| `DECOMP_GUARD_MUX4` | `4` | `2` | `μ = 2` toggle-gated MUX | `DECOMPOSABLE_FUNCTIONAL` | Gated control functional |
| `REDUNDANT_DUMMY4` | `3` | `2` | Dead variable `x3`, `μ = 2` | `DECOMPOSABLE_FUNCTIONAL` | Vacuous-variable functional |

---

## 3. Brine-Candidate Collapse & Guard Wall (`VB-H2` & `VB-H6`)

| Disguised Control Functional | Full SOP Literals | Brine-Collapsed Literals | Literal Reduction | Legal-State Errors | Forbidden Brine States | Unguarded Silent Leaks | Guarded Leaks |
|---|---:|---:|---:|---:|---:|---:|---:|
| `SCHMITT_GUARDED_DISPATCH` | `12` | `5` | **`-58.33%`** | `0` | `5` | `5` | **`0`** |
| `UMLAUT_PEEL_CONTROL` | `6` | `2` | **`-66.67%`** | `0` | `9` | `9` | **`0`** |
| `NOISE_CUBE_ONEHOT_PRIORITY` | `8` | `2` | **`-75.00%`** | `0` | `11` | `10` | **`0`** |
| `PLUTO_CHARON_VL_SYNC_GATE` | `10` | `6` | **`-40.00%`** | `0` | `8` | `4` | **`0`** |
| **Total / Mean** | `36` | `15` | **`-60.00%`** | **`0`** | `33` | **`28 (84.85%)`** | **`0`** |

### Engineering Invariants
1. **Separate floor from ceiling before compressing:** `DISGUISED_THRESH34` and `DISGUISED_EXACT2_4` look like 4-variable functionals in RTL but have Ashenhurst column multiplicity `μ = 3` across every 2-input partition; they are irreducible elementals. Conversely, `NOISE_CUBE_ONEHOT_PRIORITY` looks like an 8-literal control block until its 11 unreachable multi-hot states (Brine) collapse it to 2 literals (`-75.0%`).
2. **Never commit lossy bytecode to Verified Ledger (`VB-H5`):** Lossy n-gram LUT templates compress recurring hardware motifs (`180 B` vs `572 B` Shannon-random, `+76.87 pp`), making them effective proposal dictionaries for synthesis search. Committed executable bytecode must be lossless and CEC-verified (`118 B` raw covers all 3 verified circuits: `OP_UMLAUT` `8 LUT4` + `NOISE_CUBE` `14 LUT4` + `ATOMIC_BRINE_SIEVE` `6 LUT4`).
3. **Never separate Brine-collapsed logic from its 1-bit Brine guard (`VB-H6`):** Quine–McCluskey assigns `1` to forbidden Brine minterms whenever doing so eliminates literals. Without `rtl/flea_atomic_brine_sieve_op.v`'s `fail_closed = toggle_enable & (domain_brine | (~cec_verified) | conflict_in)` gate (`6 SB_LUT4 / 0 FF / 0 mul`), `84.85%` of forbidden inputs silently trigger active outputs.

---

## 4. Reproduce Offline

```bash
python3 -B experiments/verify_verilog_atomic_brine_sieve.py
sha256sum -c --quiet SHA256SUMS.txt
```

Requires Python 3.10+, `numpy`, `matplotlib`, and optional `iverilog` + `yosys` for RTL exhaustive simulation and iCE40/CMOS2 synthesis. Reference run (`results/verilog_atomic_brine_sieve_results.json`): `AMD Ryzen 9 5900XT 16-Core Processor` (`32` logical CPUs), `62.69 GiB` RAM, `Linux-6.8.0-149-generic-x86_64`, Python `3.14.9`, NumPy `2.5.5`, `iverilog 12.0`, `Yosys 0.33`; `NPN-222` enum `0.049 s`, Icarus/Yosys RTL verification `0.566 s`, total wall `1.158 s`, peak RSS `99.08 MiB`.
