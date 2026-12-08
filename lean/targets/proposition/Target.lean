import Mathlib

open Matrix NormedSpace

/-- All ordered words in two letters, with the given counts (true = first letter). -/
def hageleWords : ℕ → ℕ → List (List Bool)
  | 0, 0 => [[]]
  | 0, b + 1 => (hageleWords 0 b).map (false :: ·)
  | a + 1, 0 => (hageleWords a 0).map (true :: ·)
  | a + 1, b + 1 =>
    (hageleWords a (b + 1)).map (true :: ·) ++
      (hageleWords (a + 1) b).map (false :: ·)

/-- Multiplication of the matrices in the listed order. -/
noncomputable def hageleEval {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    List Bool → Matrix (Fin d) (Fin d) ℂ
  | [] => 1
  | true :: w => A * hageleEval A B w
  | false :: w => B * hageleEval A B w

/-- The real part of the mean trace over the seventy words with counts (4,4). -/
noncomputable def hageleMeanTrace {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  ((hageleWords 4 4).map fun w => (Matrix.trace (hageleEval A B w)).re).sum / 70

/-- Hägele's lower refined BMV inequality at (4,4), for arbitrary finite size. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (H K : Matrix (Fin d) (Fin d) ℂ),
    H.IsHermitian → K.IsHermitian →
      (Matrix.trace (exp ((4 : ℝ) • H + (4 : ℝ) • K))).re ≤
        hageleMeanTrace (exp H) (exp K)
