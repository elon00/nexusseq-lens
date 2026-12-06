import LeanVerify.Correctness
namespace LeanVerify
def nexusseq_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nexusseq_lensMint nexusseq_lensInit 2 (2 * nexusseq_lensUnitCostWei)).isSome = true := by decide
example : nexusseq_lensMint { nexusseq_lensInit with locked := 2 } 1 nexusseq_lensUnitCostWei = none := by decide
example : nexusseq_lensAcceptOwner nexusseq_lensInit 0 = none := by decide
end LeanVerify
