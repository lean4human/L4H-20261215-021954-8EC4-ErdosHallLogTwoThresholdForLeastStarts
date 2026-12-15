import Mathlib

open Nat Filter Finset
open scoped Asymptotics Topology Nat

noncomputable def erdos394LeastStart (k n : ℕ) : ℕ :=
  sInf {m : ℕ | 0 < m ∧ n ∣ ∏ j ∈ range k, (m + j)}

noncomputable def erdos394Sum (k : ℕ) (x : ℝ) : ℝ :=
  ∑ n ∈ Icc 1 ⌊x⌋₊, (erdos394LeastStart k n : ℝ)

def wishpool_target_prop : Prop :=
  ∀ α : ℝ, α < Real.log 2 →
    erdos394Sum 2 =O[atTop] (fun x : ℝ ↦ x ^ 2 / (Real.log x) ^ α)
