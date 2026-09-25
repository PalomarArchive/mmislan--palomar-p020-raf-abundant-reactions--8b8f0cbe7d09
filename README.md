# Abundant reactions in RAF families with a food-ready RAF or at most two non-food-ready reactions, and equivalence with the union-closed sets conjecture

Michael Mislan

In a catalytic reaction system with finitely many reactions, a RAF is a nonempty set of reactions whose reactants are produced from the food set by iterated closure under the selected reactions and whose reactions are each catalysed by a molecule of that closure. Steel ([arXiv:2305.16714v4](https://arxiv.org/abs/2305.16714v4), Section 4) asked whether some reaction always lies in at least half of the RAFs. Call a reaction food-ready if all its reactants are food, and abundant if it lies in at least half of the sets in the family formed by the RAFs and the empty set. If some RAF U consists entirely of food-ready reactions, then some reaction of U is abundant, with no condition on the other reactions. If every reaction of the system, except at most two, is food-ready and the system has a RAF, then some reaction is abundant. Finally, the statement that every catalytic reaction system with finitely many reactions and a RAF has an abundant reaction is equivalent to Frankl's union-closed sets conjecture in the form: every finite union-closed family containing the empty set and a nonempty set has an element lying in at least half of its members.

[Formal statements](Registry/P020/Challenge.lean) · [Proof](Registry/P020/Solution.lean) · [Manuscript](papers/P020/paper.pdf) · [Metadata](entries/P020/formalization.yaml) · [Claim correspondence](entries/P020/CLAIM-EVIDENCE.md)

Lean and Mathlib are pinned by `lean-toolchain` and `lake-manifest.json`; the selected declarations and permitted axioms are in [the Comparator configuration](entries/P020/comparator.json).
