import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Convex.Function
import Mathlib.Logic.Function.Basic

open Set

/-- Binary Rényi entropy, continuously extended to the Shannon order. -/
noncomputable def cachinBinaryEntropy (α p : ℝ) : ℝ :=
  if α = 1 then Real.binEntropy p
  else (1 / (1 - α)) * Real.log (p ^ α + (1 - p) ^ α)

/-- The inverse of binary Rényi entropy on the probability branch [0, 1/2]. -/
noncomputable def cachinEntropyInverse (α : ℝ) : ℝ → ℝ :=
  Function.invFunOn (cachinBinaryEntropy α) (Icc 0 (1 / 2))

/-- The convolution of two independent binary variables. -/
def cachinBinaryConvolution (p q : ℝ) : ℝ :=
  p * (1 - q) + (1 - p) * q

/-- The scalar function associated with Cachin's conditional Rényi entropy. -/
noncomputable def cachinCombining (α x y : ℝ) : ℝ :=
  cachinBinaryEntropy α
    (cachinBinaryConvolution (cachinEntropyInverse α x) (cachinEntropyInverse α y))

/-- Hirche's Conjecture IV.18, including both ranges of real Rényi orders. -/
def wishpool_target_prop : Prop :=
  ∃ αhat : ℝ, 1 < αhat ∧ αhat < (13863 : ℝ) / 10000 ∧
    (∀ α : ℝ, 0 < α → α < αhat → ∀ y ∈ Icc 0 (Real.log 2),
      ConvexOn ℝ (Icc 0 (Real.log 2)) (fun x => cachinCombining α x y)) ∧
    (∀ α : ℝ, 2 ≤ α → ∀ y ∈ Icc 0 (Real.log 2),
      ConcaveOn ℝ (Icc 0 (Real.log 2)) (fun x => cachinCombining α x y))
