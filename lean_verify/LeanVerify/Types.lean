-- Grounded in nexusseq-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nexusseq_lensUnitCostWei : Nat := 100000
def nexusseq_lensMaxCap : Nat := 10000
def nexusseq_lensDecimals : Nat := 18
inductive NexusseqLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
