-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.SelfReferentialDoublingFirstOccurrence

open D5.S1.Recurrence.Invariants.SelfReferentialDoublingFirstOccurrence (a T alkan_a335901)

private theorem a335901Term_eq_upstream (n : ℕ) : a335901Term n = a n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => simp only [a335901Term, a]
    | succ n =>
      cases n with
      | zero => rw [Nat.zero_add, a335901Term, a]
      | succ n =>
        have hprev : a335901Term (n + 1) = a (n + 1) :=
          ih (n + 1) (by omega)
        have hquot :
            a335901Term ((n + 1) / a (n + 1)) = a ((n + 1) / a (n + 1)) :=
          ih ((n + 1) / a (n + 1))
            (lt_of_le_of_lt (Nat.div_le_self _ _) (by omega))
        simp only [a335901Term, a, hprev, hquot]

private theorem a117261Term_eq_upstream (r : ℕ) : a117261Term r = T r := by
  induction r with
  | zero => simp only [a117261Term, T]
  | succ r ih => simp only [a117261Term, T, ih]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  simpa only [a335901Term_eq_upstream, a117261Term_eq_upstream] using alkan_a335901
