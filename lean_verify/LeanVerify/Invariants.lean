import LeanVerify.Transitions
namespace LeanVerify
def patentSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= patentMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
