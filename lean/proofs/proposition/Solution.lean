-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Quantum.Analysis.RefinedBMV44

open Matrix

private theorem words_eq (a b : ℕ) : hageleWords a b = RefinedBMV.balancedWords a b := by
  induction a, b using hageleWords.induct <;>
    simp_all [hageleWords, RefinedBMV.balancedWords]

private theorem eval_eq {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) (w : List Bool) :
    hageleEval A B w = RefinedBMV.evalWord A B w := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [hageleEval, RefinedBMV.evalWord, ih]

private theorem meanTrace_eq {d : ℕ} (A B : Matrix (Fin d) (Fin d) ℂ) :
    hageleMeanTrace A B =
      ((RefinedBMV.balancedWords 4 4).map fun w => (trace (RefinedBMV.evalWord A B w)).re).sum / 70 := by
  simp only [hageleMeanTrace, words_eq, eval_eq]

theorem wishpool_solution : wishpool_target_prop := by
  intro d H K hH hK
  rw [meanTrace_eq, le_div_iff₀ (by norm_num : (0 : ℝ) < 70)]
  simpa only [mul_comm] using RefinedBMV.exponential_bound44 H K hH hK
