import LeanVerify.Transitions
namespace LeanVerify
def bufferx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bufferx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
