-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Codes.StabilizerGenuineEntanglementCommutationRank

open D5.S3.Quantum.Codes.StabilizerGenuineEntanglementCommutationRank in
theorem wishpool_solution : wishpool_target_prop := by
  intro N d k hN hd G hS hGE
  let upstreamG : Fin k → PauliWord N d :=
    fun i => ⟨(G i).phase, (G i).x, (G i).z⟩
  exact result N d k hN hd upstreamG hS hGE
