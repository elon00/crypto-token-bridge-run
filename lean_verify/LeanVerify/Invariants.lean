import LeanVerify.Transitions
namespace LeanVerify
def crypto_token_bridge_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crypto_token_bridge_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
