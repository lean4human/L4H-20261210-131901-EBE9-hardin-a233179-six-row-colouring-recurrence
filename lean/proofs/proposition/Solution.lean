-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233179Ladder

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233179_count_eq (n : ℕ) :
    HardinA233179.count n = HardinA233179Ladder.a n := by
  unfold HardinA233179.count HardinA233179Ladder.a
  apply congrArg Finset.card
  ext A
  simp only [Finset.mem_filter, HardinA233179.Legal, HardinA233179.Normal,
    HardinA233179Ladder.Legal, HardinA233179Ladder.normal]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hardinA233179_count_eq] using
    HardinA233179Ladder.result
