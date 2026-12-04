import LeanVerify.Transitions
namespace LeanVerify
def nodexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nodexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
