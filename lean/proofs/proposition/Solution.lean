-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Permutation.MultisetRookEulerianRealRootednessRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact D5.S3.Combinatorics.Permutation.MultisetRookEulerianRealRootednessRefutation.result (by
    intro n k lam content hn hpositive hmonotone htotal
    exact (h n k lam content hn hpositive hmonotone htotal).1)
