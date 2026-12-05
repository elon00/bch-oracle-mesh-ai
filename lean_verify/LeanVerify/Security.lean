import LeanVerify.Invariants
namespace LeanVerify
theorem bch_oracle_mesh_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_oracle_mesh_aiMint st amt val = none := by
  simp [bch_oracle_mesh_aiMint, hLock]

theorem bch_oracle_mesh_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_oracle_mesh_aiUnitCostWei) : bch_oracle_mesh_aiMint st amt val = none := by
  unfold bch_oracle_mesh_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_oracle_mesh_ai_zero_owner_rejected (st : ContractState) :
    bch_oracle_mesh_aiAcceptOwner st 0 = none := by
  simp [bch_oracle_mesh_aiAcceptOwner]
end LeanVerify
