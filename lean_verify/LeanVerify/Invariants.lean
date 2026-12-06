import LeanVerify.Transitions
namespace LeanVerify
def voltax_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voltax_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
