import LeanVerify.Correctness
namespace LeanVerify
def bch_oracle_mesh_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_oracle_mesh_aiMint bch_oracle_mesh_aiInit 2 (2 * bch_oracle_mesh_aiUnitCostWei)).isSome = true := by decide
example : bch_oracle_mesh_aiMint { bch_oracle_mesh_aiInit with locked := 2 } 1 bch_oracle_mesh_aiUnitCostWei = none := by decide
example : bch_oracle_mesh_aiAcceptOwner bch_oracle_mesh_aiInit 0 = none := by decide
end LeanVerify
