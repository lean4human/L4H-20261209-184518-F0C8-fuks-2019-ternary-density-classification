import Mathlib.Data.ZMod.Defs
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Rat.Defs
import Mathlib.Order.Interval.Set.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum

/-- The ternary local rule encoded by a Wolfram number. -/
def FuksProcykDCP.wolfram (N : ℕ) (a b c : Fin 3) : Fin 3 :=
  ⟨N / 3 ^ (9 * a.val + 3 * b.val + c.val) % 3, Nat.mod_lt _ (by norm_num)⟩

/-- The first rule in Conjecture 1. -/
def FuksProcykDCP.ruleF : Fin 3 → Fin 3 → Fin 3 → Fin 3 := FuksProcykDCP.wolfram 6478767664173

/-- The second rule in Conjecture 1. -/
def FuksProcykDCP.ruleG : Fin 3 → Fin 3 → Fin 3 → Fin 3 := FuksProcykDCP.wolfram 7580606234490

/-- One synchronous update on a periodic configuration. -/
def FuksProcykDCP.step {L : ℕ} (f : Fin 3 → Fin 3 → Fin 3 → Fin 3) (x : ZMod L → Fin 3) : ZMod L → Fin 3 :=
  fun i => f (x (i - 1)) (x i) (x (i + 1))

/-- The sum of the cell values normalized by twice the length. -/
def FuksProcykDCP.rho {L : ℕ} [NeZero L] (x : ZMod L → Fin 3) : ℚ :=
  (∑ i, ((x i : ℕ) : ℚ)) / (2 * L)

/-- Fukś–Procyk Conjecture 1, arXiv:2002.08924v1. -/
def wishpool_target_prop : Prop :=
  ∀ (L : ℕ) [NeZero L] (x : ZMod L → Fin 3), (∃ i, x i = 0) →
    (FuksProcykDCP.rho x ∈ Set.Ico (0 : ℚ) (2 / 3) → (FuksProcykDCP.step FuksProcykDCP.ruleG)^[L] ((FuksProcykDCP.step FuksProcykDCP.ruleF)^[L] x) = fun _ => 0) ∧
    (FuksProcykDCP.rho x ∈ Set.Ioo (2 / 3 : ℚ) (3 / 4) → (FuksProcykDCP.step FuksProcykDCP.ruleG)^[L] ((FuksProcykDCP.step FuksProcykDCP.ruleF)^[L] x) = fun _ => 1) ∧
    (FuksProcykDCP.rho x ∈ Set.Ioo (3 / 4 : ℚ) 1 → (FuksProcykDCP.step FuksProcykDCP.ruleG)^[L] ((FuksProcykDCP.step FuksProcykDCP.ruleF)^[L] x) = fun _ => 2)
