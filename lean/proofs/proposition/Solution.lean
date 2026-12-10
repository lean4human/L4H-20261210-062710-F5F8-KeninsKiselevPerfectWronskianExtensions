-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.HomologicalAlgebra.WronskianPerfectLonelyAlgebra

theorem wishpool_solution : wishpool_target_prop := by
  intro d k hd hk
  have h := D5.S3.HomologicalAlgebra.WronskianPerfectLonelyAlgebra.result
  unfold D5.S3.HomologicalAlgebra.WronskianPerfectLonelyAlgebra.claim at h
  exact ⟨h ℝ d k hd hk, h ℂ d k hd hk⟩
