import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Nat.Prime.Basic

noncomputable def sureshCount (n : ℕ) : ℕ :=
  ((Nat.Partition.distincts n).filter fun p => Nat.Prime (n + p.parts.prod)).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    (∀ p ∈ Nat.Partition.distincts n,
      (∀ d : ℕ, 1 < d → d ∣ n → d ∣ p.parts.prod →
        d ∣ n + p.parts.prod ∧ d < n + p.parts.prod ∧ ¬ Nat.Prime (n + p.parts.prod)) ∧
      (Nat.Prime (n + p.parts.prod) →
        (∀ x ∈ p.parts, Nat.Coprime x n) ∧
        (Even n → (∀ x ∈ p.parts, Odd x) ∧ Even p.parts.card) ∧
        (Odd n → 1 < n → ∃ x ∈ p.parts, Even x))) ∧
    sureshCount n ≤ (Nat.Partition.restricted n (fun x => Nat.Coprime x n)).card
