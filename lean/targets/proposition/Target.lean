import Mathlib

open Finset

variable {α : Type} [DecidableEq α]

inductive DubinPeled.Atomic (d : ℕ) : Finset α → Finset (Finset α) → Prop where
  | leaf (V : Finset α) (size : V.card = d + 1) : DubinPeled.Atomic d V {V}
  | split {U V : Finset α} {F H : Finset (Finset α)}
      (left : DubinPeled.Atomic d U F) (right : DubinPeled.Atomic d V H)
      (overlap : (U ∩ V).card = d) : DubinPeled.Atomic d (U ∪ V) (F ∪ H)


noncomputable def totalCount (d k : ℕ) : ℕ :=
  ({F : Finset (Finset (Fin k)) | DubinPeled.Atomic d Finset.univ F} : Set _).ncard

noncomputable def correction (d : ℕ) (u : ℝ) : ℝ :=
  ((d : ℝ)-1)*u/(1-u)*Real.log u - 2*Real.log (1-u)

noncomputable def etaBound (d : ℕ) (b : ℝ) : ℝ :=
  max (correction d b) (correction d (2*b))

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ b : ℝ, 0 < b → b < 1/2 →
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ k ≥ N,
      (totalCount d k : ℝ) ≤ (k : ℝ)^(d*k) *
        Real.exp ((1 - Real.log (Nat.factorial (d+1)) + etaBound d b + ε)*k)