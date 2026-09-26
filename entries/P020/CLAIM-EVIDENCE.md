# P020: claim-to-evidence correspondence

Source-reading review dated 2026-09-24. No Lean was executed for this review.

This is an agent-assisted reading of `Registry/P020/Challenge.lean`, the proof
sources imported by `Registry/P020/Solution.lean`, and the companion manuscript
(`papers/P020/paper.pdf`). It is not an independent human review.
The official local verification completed at 2026-09-25T20:07:19.040415+00:00 on Lean 4.35.0-rc2: Solution compilation, exact Comparator comparison and con-ron, NanoDa and Lean kernel checks passed. This presentation candidate preserves all proof, Challenge, Comparator and pinned dependency files of the verified candidate. This records local verification completed before submission. Subsequent exact-commit Palomar cloud verification and editorial review are recorded by Palomar separately.

Notation. `fixedFamily Q C` is the finite family of all RAFs of `Q` (sets
`S` with `IsRAF Q C S`: nonempty, food-generated through the iterated closure
`closureAt`, and every reaction catalysed by a molecule of that closure)
together with `∅`; this is the manuscript's family F(Q). `rafFamily Q C` omits
`∅`, and `frequency Q C r` counts members of `rafFamily` containing `r`.
`SeedReaction Q r` means `Q.inputs r ⊆ Q.food` ("food-ready").
`RAFFixedFrankl Q C` is: if `rafFamily Q C` is nonempty then some `r` has
`(rafFamily Q C).card + 1 ≤ 2 * frequency Q C r`, i.e. `r` lies in at least
half of the members of `fixedFamily` (the empty set counted). This
empty-inclusive "abundance" is slightly stronger than Steel's question, which
counts nonempty RAFs only.

## Selected declarations

### `RAF.Frankl.elementary_core_exists_abundant`

Formal content. For types `M`, `R` with `[DecidableEq M] [Fintype R]
[DecidableEq R]`, every `Q : CRS M R`, `C : Catalysis M R` and `U : Finset R`:
if `IsRAF Q C U` and `∀ r ∈ U, SeedReaction Q r`, then
`∃ r ∈ U, (fixedFamily Q C).card ≤ 2 * ((fixedFamily Q C).filter (r ∈ ·)).card`.

Informal claim. If a finite catalytic reaction system contains a viable
elementary core (a nonempty RAF of food-ready reactions), then some reaction of
that core lies in at least half of all RAFs together with the empty set. No
hypothesis restricts the other reactions or catalytic feedback into the core.

Manuscript. Theorem 1.1 / Theorem 4.1 (`thm:core`), the witness clause of
(4). The fibre inequality (3) and the global average inequality in (4) are
proved in the manuscript and in `proofs/RAF/Frankl/ReactionExtension.lean`
(`extensionFibre_average`) but are not themselves selected.

Evidence. Historical receipt
`migration/historical-receipts/418bc3a16b57313b3c76.json` (Lean v4.30.0,
root `StructuralMain.lean`) and `383b9cd34d10d6c8fae9.json` (root
`TwoGate.lean`); axioms `propext`, `Classical.choice`, `Quot.sound`. The
recorded elaborated type matches the Challenge statement by reading. Subsequent full target verification is recorded above.

### `RAF.Frankl.two_nonfood_rafFixedFrankl`

Formal content. Same type context; for `Q`, `C` and reactions `a b : R` (not
necessarily distinct): if every reaction `r` with `r ≠ a` and `r ≠ b`
satisfies `SeedReaction Q r`, then `RAFFixedFrankl Q C`.

Informal claim. If a finite system has a RAF and at most two reactions whose
reactants are not all food, then some reaction lies in at least half of all
RAFs together with the empty set. The existence of a RAF is the premise inside
`RAFFixedFrankl`, not a separate hypothesis.

Manuscript. Corollary 5.7 (`cor:two`), via Theorem 4.1 and Lemma 5.6
(`lem:transversal`, formal RAF form `two_hit_rafFixedFrankl`).

Evidence. Historical receipt `383b9cd34d10d6c8fae9.json` (root
`TwoGate.lean`), same three axioms; elaborated type matches by reading.
Subsequent full target verification is recorded above.

### `RAF.Frankl.PairGadget.all_rafFixedFrankl_iff_all_unionClosedFrankl`

Formal content. At a fixed universe `u`:
`(∀ (M R : Type u) [Fintype R] [DecidableEq M] [DecidableEq R] (Q : CRS M R)
(C : Catalysis M R), RAFFixedFrankl Q C) ↔ (∀ (U : Type u) [Fintype U]
[DecidableEq U] (D : UnionClosedData U), UnionClosedFrankl D)`.
`UnionClosedData U` is a finite family of finite subsets of `U` containing
`∅` and closed under binary union. `UnionClosedFrankl D` is: if
`D.family.erase ∅` is nonempty then some `i : U` has
`D.family.card ≤ 2 * (D.family.filter (i ∈ ·)).card`.

Informal claim. The empty-inclusive half-frequency statement for every finite
catalytic reaction system is logically equivalent to Frankl's union-closed
sets conjecture. Neither side is asserted; this is an equivalence only.

Manuscript. Theorem 8.4 (`thm:equiv`), the equivalence (a)⇔(b). Item (c)
(the sparse coreless class) is a paper corollary using Theorem 8.2 and
Proposition 8.3; it is not part of the selected statement. The direction
(b)⇒(a) uses the producer–gate construction `PairGadget.crs`; (a)⇒(b) uses
that `fixedFamily` is union-closed.

Evidence. Historical receipt `0cf25d3ba62aa11a7893.json` (root
`PairStructural.lean`; the theorem is defined in `PairGadget.lean`), same
three axioms; elaborated type matches by reading. Subsequent full target verification is recorded above.

## Literature correspondence

Primary source: Mike Steel, "Interior operators and their relationship to
autocatalytic networks", Acta Biotheoretica 71(4), article 21 (2023),
doi:10.1007/s10441-023-09472-8, arXiv:2305.16714. In its concluding section
Steel asks whether there is always a reaction lying in at least half of the
RAFs, for an elementary or a general catalytic reaction system. Frankl's
conjecture is cited in the manuscript through P. Frankl, "Extremal set
systems", Handbook of Combinatorics vol. 2 (1995), and Bruhn–Schaudt's survey.

What the entry settles:

- The elementary branch of Steel's question, and more generally every system
  containing a viable elementary core, in the stronger empty-inclusive form.
- Every system with at most two non-food-ready reactions.
- The general branch is not settled. It is shown equivalent (at each universe
  level) to Frankl's union-closed sets conjecture, which remains open.

## Evidence boundary

- No unrestricted RAF abundance or Frankl result is claimed or formalized.
- The equivalence is stated at a single universe `u`, with `M` and `R` in the
  same universe, and uses union-closed families that contain `∅` and have a
  nonempty member. The standard conjecture ("every finite union-closed family
  other than {∅}") is equivalent after adjoining `∅`; that step is ordinary
  mathematics, not part of the selected statement.
- `R` must be a `Fintype`; `M` need not be finite (a harmless generalisation of
  the manuscript's finite molecule set).
- Not selected, though present in the proof sources or the manuscript: the fibre
  and weighted forms, the cycle and disjoint-core corollaries, the projection and
  defect diagnostics, exact-ground realisability and the antimatroid corollary,
  the sparse two-round universality theorem, and Theorem 8.4(c). The manuscript's
  appendix records which of these were compiled historically; several examples
  and algorithms are checked only by hand or by script.
- Historical receipts describe the original Lean 4.30 checks; the full target-toolchain pass is recorded above.

Primary preprint: https://arxiv.org/abs/2305.16714v4
