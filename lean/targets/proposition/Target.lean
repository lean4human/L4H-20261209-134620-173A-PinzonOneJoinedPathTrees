import Mathlib

def wishpool_target_prop : Prop :=
  ∀ {V : Type*} [Finite V] (G : SimpleGraph V), G.IsTree →
    ∀ m : ℕ, m = 1 ∨ m = 2 → ∀ requireJoin : Bool,
      let oneJoined : Prop :=
        ∃ k : ℕ,
          ∃ block : V → Fin (k + 1),
            ∃ length : Fin (k + 1) → ℕ,
              ∃ path : ∀ i, Fin (length i + 1) ≃ {x // block x = i},
                ∃ label : ∀ i, Fin (length i + 1) ≃ {x // block x = i},
                  (∀ i a b, G.Adj (path i a).val (path i b).val ↔
                    a.val + 1 = b.val ∨ b.val + 1 = a.val) ∧
                  (∀ x y, block x ≠ block y →
                    (G.Adj x y ↔
                      ((block x).val + 1 = (block y).val ∧
                        x = (label (block x) (Fin.last (length (block x)))).val ∧
                        y = (label (block y) 0).val) ∨
                      ((block y).val + 1 = (block x).val ∧
                        y = (label (block y) (Fin.last (length (block y)))).val ∧
                        x = (label (block x) 0).val))) ∧
                  (requireJoin = true → 0 < k) ∧
                  ∀ i, m ≤ length i + 1
      let spineCut : Prop :=
        ∃ C : Set (Sym2 V),
          (∃ a b, ∃ p : G.Walk a b, p.IsPath ∧ C ⊆ {e | e ∈ p.edges}) ∧
          (requireJoin = true → C.Nonempty) ∧
          ∀ x,
            let d := (G.neighborSet x).ncard
            let c := (C ∩ G.incidenceSet x).ncard
            d - c ≤ 2 ∧ (m = 1 → c = 2 → d = 2) ∧ (m = 2 → c ≤ 1 ∧ 1 ≤ d - c)
      oneJoined ↔ spineCut
