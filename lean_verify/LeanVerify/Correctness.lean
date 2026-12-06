import LeanVerify.Security
namespace LeanVerify
theorem tachyon_chronos_sequencer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tachyon_chronos_sequencerMint st amt val = some st') :
    st'.totalSupply <= tachyon_chronos_sequencerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tachyon_chronos_sequencerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tachyon_chronos_sequencer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tachyon_chronos_sequencerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tachyon_chronos_sequencerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
