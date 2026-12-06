import LeanVerify.Correctness
namespace LeanVerify
def tachyon_chronos_sequencerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tachyon_chronos_sequencerMint tachyon_chronos_sequencerInit 2 (2 * tachyon_chronos_sequencerUnitCostWei)).isSome = true := by decide
example : tachyon_chronos_sequencerMint { tachyon_chronos_sequencerInit with locked := 2 } 1 tachyon_chronos_sequencerUnitCostWei = none := by decide
example : tachyon_chronos_sequencerAcceptOwner tachyon_chronos_sequencerInit 0 = none := by decide
end LeanVerify
