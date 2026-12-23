import Target
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset
import Mathlib.Algebra.BigOperators.Group.Multiset.Basic
import Mathlib.Algebra.Ring.Parity

open scoped Classical

private theorem sureshRestriction.common_divisor {n d : ℕ} (p : n.Partition)
    (hn : 0 < n) (hd : 1 < d) (hdn : d ∣ n) (hdp : d ∣ p.parts.prod) :
    d ∣ n + p.parts.prod ∧ d < n + p.parts.prod ∧ ¬ Nat.Prime (n + p.parts.prod) := by
  have hprod : 0 < p.parts.prod := Multiset.prod_pos fun _ hx => p.parts_pos hx
  have hlt : d < n + p.parts.prod := by
    have := Nat.le_of_dvd hn hdn
    omega
  have hsum := dvd_add hdn hdp
  refine ⟨hsum, hlt, fun hp => ?_⟩
  rcases (Nat.dvd_prime hp).mp hsum with heq | heq <;> omega

private theorem sureshRestriction.parts_coprime {n : ℕ} (p : n.Partition)
    (hn : 0 < n) (hp : Nat.Prime (n + p.parts.prod)) :
    ∀ x ∈ p.parts, Nat.Coprime x n := by
  intro x hx
  rw [Nat.coprime_iff_gcd_eq_one]
  by_contra hne
  have hg : 0 < Nat.gcd x n := Nat.gcd_pos_of_pos_right _ hn
  have hdprod := (Nat.gcd_dvd_left x n).trans (Multiset.dvd_prod hx)
  exact (sureshRestriction.common_divisor p hn (by omega) (Nat.gcd_dvd_right x n) hdprod).2.2 hp

private theorem sureshRestriction.parity_of_odd_parts (s : Multiset ℕ)
    (h : ∀ x ∈ s, Odd x) : s.sum % 2 = s.card % 2 ∧ Odd s.prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | @cons x s ih =>
    have hx := h x (Multiset.mem_cons_self _ _)
    have htail := ih (fun y hy => h y (Multiset.mem_cons_of_mem hy))
    rw [Multiset.sum_cons, Multiset.card_cons, Multiset.prod_cons, Nat.add_mod, htail.1]
    have hxmod : x % 2 = 1 := Nat.odd_iff.mp hx
    exact ⟨by rw [hxmod, Nat.add_comm 1]; exact (Nat.add_mod s.card 1 2).symm, hx.mul htail.2⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  constructor
  · intro p _
    refine ⟨fun _ => sureshRestriction.common_divisor p hn, ?_⟩
    intro hp
    refine ⟨sureshRestriction.parts_coprime p hn hp, ?_, ?_⟩
    · intro he
      have hodd : ∀ x ∈ p.parts, Odd x := by
        intro x hx
        rw [← Nat.not_even_iff_odd]
        exact fun hxe => (sureshRestriction.common_divisor p hn (by decide)
          (even_iff_two_dvd.mp he) ((even_iff_two_dvd.mp hxe).trans (Multiset.dvd_prod hx))).2.2 hp
      refine ⟨hodd, Nat.even_iff.mpr ?_⟩
      rw [← (sureshRestriction.parity_of_odd_parts _ hodd).1, p.parts_sum]
      exact Nat.even_iff.mp he
    · intro ho hgt
      by_contra! h
      have hodd (x : ℕ) (hx : x ∈ p.parts) : Odd x := Nat.not_even_iff_odd.mp (h x hx)
      have hprod := (sureshRestriction.parity_of_odd_parts _ hodd).2
      have htwo := hp.even_iff.mp (ho.add_odd hprod)
      have hpos : 0 < p.parts.prod := Multiset.prod_pos fun _ hx => p.parts_pos hx
      omega
  · apply Finset.card_le_card
    intro p hp
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      sureshRestriction.parts_coprime p hn (Finset.mem_filter.mp hp).2⟩
