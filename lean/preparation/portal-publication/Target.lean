import Mathlib

def erdosSuranyiHasDistinctMultiples (A : Finset ℕ) (m : ℤ) (L : ℕ) : Prop :=
  ∃ x : ℕ → ℤ,
    Set.InjOn x (A : Set ℕ) ∧
      ∀ a ∈ A, m < x a ∧ x a ≤ m + (L : ℤ) ∧ (a : ℤ) ∣ x a

def erdosSuranyiAdmissible (n : ℕ) (c : ℝ) : Prop :=
  ∀ A : Finset ℕ, A.card = n → (∀ a ∈ A, 2 ≤ a) →
    ∀ (m : ℤ) (L : ℕ),
      c * ((A.sup id : ℕ) : ℝ) ≤ (L : ℝ) → erdosSuranyiHasDistinctMultiples A m L

noncomputable def erdosSuranyiIntervalMultiplier (n : ℕ) : ℝ :=
  sInf {c : ℝ | erdosSuranyiAdmissible n c}

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 3 ≤ N ∧ ∀ n : ℕ, N ≤ n →
    Real.exp ((Real.log 2 / 2 - ε) *
      (Real.log (n : ℝ) / Real.log (Real.log (n : ℝ)))) ≤
      erdosSuranyiIntervalMultiplier n
