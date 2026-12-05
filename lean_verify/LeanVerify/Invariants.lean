import LeanVerify.Transitions
namespace LeanVerify
def nexusseq_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nexusseq_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
