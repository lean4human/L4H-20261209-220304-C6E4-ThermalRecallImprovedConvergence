import Mathlib

open scoped BigOperators

/-- Exchange two populations, successively following the word. -/
def ThermalRecallTruncation.applySwaps {d : ℕ} (p : Fin d → ℝ)
    (w : List (Fin d × Fin d)) : Fin d → ℝ :=
  w.foldl (fun r z => r ∘ Equiv.swap z.1 z.2) p

/-- Two-level thermalisation at β = 0 (Eq. (14)). -/
noncomputable def ThermalRecallTruncation.average {d n : ℕ} (a b : Fin d × Fin n)
    (v : Fin d × Fin n → ℝ) : Fin d × Fin n → ℝ :=
  fun x => if x = a ∨ x = b then (v a + v b) / 2 else v x

/-- Increasing first memory index, then increasing second memory index (Eqs. (15)–(16)). -/
noncomputable def ThermalRecallTruncation.block {d : ℕ} (n : ℕ) (i j : Fin d)
    (v : Fin d × Fin n → ℝ) : Fin d × Fin n → ℝ :=
  (List.finRange n).foldl
    (fun u k => (List.finRange n).foldl
      (fun u l => ThermalRecallTruncation.average (i, k) (j, l) u) u) v

/-- Couple the system to a uniform memory. -/
noncomputable def ThermalRecallTruncation.joint {d : ℕ} (n : ℕ) (p : Fin d → ℝ) :
    Fin d × Fin n → ℝ :=
  fun x => p x.1 * (n : ℝ)⁻¹

/-- The marginal over the memory coordinate (Eq. (17)). -/
noncomputable def ThermalRecallTruncation.marginal {d n : ℕ}
    (v : Fin d × Fin n → ℝ) : Fin d → ℝ :=
  fun i => ∑ k, v (i, k)

/-- Reset the memory while preserving the system marginal. -/
noncomputable def ThermalRecallTruncation.reset {d n : ℕ} (v : Fin d × Fin n → ℝ) :
    Fin d × Fin n → ℝ :=
  ThermalRecallTruncation.joint n (ThermalRecallTruncation.marginal v)

/-- Protocol with intermediate memory resets removed (Eq. (19b)). -/
noncomputable def ThermalRecallTruncation.truncatedOutput {d : ℕ} (n : ℕ) (p : Fin d → ℝ)
    (w : List (Fin d × Fin d)) : Fin d → ℝ :=
  ThermalRecallTruncation.marginal (w.foldl
    (fun v z => ThermalRecallTruncation.block n z.1 z.2 v)
    (ThermalRecallTruncation.joint n p))

/-- Protocol with a memory reset after each block (Eq. (19a)). -/
noncomputable def ThermalRecallTruncation.resetOutput {d : ℕ} (n : ℕ) (p : Fin d → ℝ)
    (w : List (Fin d × Fin d)) : Fin d → ℝ :=
  ThermalRecallTruncation.marginal (w.foldl
    (fun v z => ThermalRecallTruncation.reset (ThermalRecallTruncation.block n z.1 z.2 v))
    (ThermalRecallTruncation.joint n p))

/-- Each step is adjacent in the current ideal population order and increases inversion length. -/
def ThermalRecallTruncation.IsReducedNeighbourWord {d : ℕ} (p : Fin d → ℝ) :
    List (Fin d × Fin d) → Prop :=
  fun w => ∀ (n : ℕ) (hn : n < w.length),
    let z := w[n]
    let r := ThermalRecallTruncation.applySwaps p (w.take n)
    z.1 < z.2 ∧ r z.2 < r z.1 ∧ ∀ c, ¬ (r z.2 < r c ∧ r c < r z.1)

/-- Total variation distance (Eq. (11)). -/
noncomputable def ThermalRecallTruncation.totalVariation {d : ℕ} (p q : Fin d → ℝ) : ℝ :=
  (1 / 2 : ℝ) * ∑ i, |p i - q i|

/-- Conjecture 1, restricted to reduced neighbour words and strictly ordered initial data. -/
def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ) (p : Fin d → ℝ) (w : List (Fin d × Fin d)),
    0 < n → (∀ i, 0 ≤ p i) → ∑ i, p i = 1 → StrictAnti p →
    ThermalRecallTruncation.IsReducedNeighbourWord p w →
    ThermalRecallTruncation.totalVariation (ThermalRecallTruncation.applySwaps p w)
      (ThermalRecallTruncation.truncatedOutput n p w) ≤
    ThermalRecallTruncation.totalVariation (ThermalRecallTruncation.applySwaps p w)
      (ThermalRecallTruncation.resetOutput n p w)
