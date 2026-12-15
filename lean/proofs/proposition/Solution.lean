-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233179Ladder

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233179_count_eq (n : ℕ) :
    HardinA233179.count n = HardinA233179Ladder.a n := by
  have legal_iff (A : Fin 6 × Fin n → Fin 6) :
      HardinA233179.Legal A ↔ HardinA233179Ladder.Legal A := by
    unfold HardinA233179.Legal HardinA233179Ladder.Legal
    unfold HardinA233179.Normal HardinA233179Ladder.normal
    exact Iff.rfl
  unfold HardinA233179.count HardinA233179Ladder.a
  apply congrArg Finset.card
  refine Finset.ext ?_
  intro A
  constructor
  · intro h
    obtain ⟨hmem, hlegal⟩ := Finset.mem_filter.mp h
    exact Finset.mem_filter.mpr ⟨hmem, (legal_iff A).mp hlegal⟩
  · intro h
    obtain ⟨hmem, hlegal⟩ := Finset.mem_filter.mp h
    exact Finset.mem_filter.mpr ⟨hmem, (legal_iff A).mpr hlegal⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  simpa only [hardinA233179_count_eq] using HardinA233179Ladder.result n
