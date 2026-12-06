import LeanVerify.Invariants
namespace LeanVerify
theorem nexusseq_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nexusseq_lensMint st amt val = none := by
  simp [nexusseq_lensMint, hLock]

theorem nexusseq_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nexusseq_lensUnitCostWei) : nexusseq_lensMint st amt val = none := by
  unfold nexusseq_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem nexusseq_lens_zero_owner_rejected (st : ContractState) :
    nexusseq_lensAcceptOwner st 0 = none := by
  simp [nexusseq_lensAcceptOwner]
end LeanVerify
