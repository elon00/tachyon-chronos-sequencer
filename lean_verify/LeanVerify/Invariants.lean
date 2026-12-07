import LeanVerify.Transitions
namespace LeanVerify
def tachyon_chronos_sequencerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tachyon_chronos_sequencerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
