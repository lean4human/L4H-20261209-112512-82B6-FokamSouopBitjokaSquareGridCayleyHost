-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.Graph.CayleyGraphs.FokamSouopBitjokaSquareGrid

theorem wishpool_solution : wishpool_target_prop := by
  intro r hr
  obtain ⟨⟨S, hzero, hneg, embedding, hcard⟩, lower⟩ :=
    D5.S3.Combinatorics.Graph.CayleyGraphs.FokamSouopBitjokaSquareGrid.result r hr
  letI : NeZero (r * (r + 2)) := ⟨Nat.ne_of_gt (Nat.mul_pos (by omega) (by omega))⟩
  constructor
  · exact ⟨ZMod (r * (r + 2)), inferInstance, inferInstance, ⟨S, hzero, hneg, embedding⟩, hcard⟩
  · rintro A _ _ ⟨T, hzeroT, hnegT, embeddingT⟩
    exact lower A T hzeroT hnegT embeddingT
