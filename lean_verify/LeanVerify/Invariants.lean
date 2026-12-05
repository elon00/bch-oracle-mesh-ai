import LeanVerify.Transitions
namespace LeanVerify
def bch_oracle_mesh_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_oracle_mesh_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
