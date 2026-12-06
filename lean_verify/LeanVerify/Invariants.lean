import LeanVerify.Transitions
namespace LeanVerify
def talos_bronze_sentinelSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= talos_bronze_sentinelMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
