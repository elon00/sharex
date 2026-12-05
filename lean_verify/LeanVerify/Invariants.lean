import LeanVerify.Transitions
namespace LeanVerify
def sharexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sharexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
