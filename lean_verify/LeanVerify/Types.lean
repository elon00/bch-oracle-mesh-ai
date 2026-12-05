-- Grounded in bch-oracle-mesh-ai (contracts/BCHORACLProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_oracle_mesh_aiUnitCostWei : Nat := 100000
def bch_oracle_mesh_aiMaxCap : Nat := 10000
def bch_oracle_mesh_aiDecimals : Nat := 9
inductive BchOracleMeshAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
