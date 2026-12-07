-- Grounded in tachyon-chronos-sequencer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tachyon_chronos_sequencerUnitCostWei : Nat := 100000
def tachyon_chronos_sequencerMaxCap : Nat := 10000
def tachyon_chronos_sequencerDecimals : Nat := 18
inductive TachyonChronosSequencerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
