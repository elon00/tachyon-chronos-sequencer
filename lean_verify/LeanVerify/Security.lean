import LeanVerify.Invariants
namespace LeanVerify
theorem tachyon_chronos_sequencer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tachyon_chronos_sequencerMint st amt val = none := by
  simp [tachyon_chronos_sequencerMint, hLock]

theorem tachyon_chronos_sequencer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tachyon_chronos_sequencerUnitCostWei) : tachyon_chronos_sequencerMint st amt val = none := by
  unfold tachyon_chronos_sequencerMint
  simp [Nat.not_le_of_lt hUnder]

theorem tachyon_chronos_sequencer_zero_owner_rejected (st : ContractState) :
    tachyon_chronos_sequencerAcceptOwner st 0 = none := by
  simp [tachyon_chronos_sequencerAcceptOwner]
end LeanVerify
