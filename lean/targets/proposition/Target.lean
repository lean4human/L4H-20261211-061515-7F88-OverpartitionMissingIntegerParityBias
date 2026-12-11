import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 27 < n →
    let Overpartition := Σ p : Nat.Partition n, ↥p.parts.toFinset.powerset
    let overpartitions : Finset Overpartition := Finset.univ
    let missingCount (overpartition : Overpartition) : ℕ :=
      let support := overpartition.1.parts.toFinset
      ((Finset.Ico 1 (support.sup id)).filter (fun r => r ∉ support)).card
    (overpartitions.filter (fun o => missingCount o % 2 = 1)).card <
      (overpartitions.filter (fun o => missingCount o % 2 = 0)).card
