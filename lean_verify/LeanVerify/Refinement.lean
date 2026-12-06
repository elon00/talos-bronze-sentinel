import LeanVerify.Correctness
namespace LeanVerify
def talos_bronze_sentinelInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (talos_bronze_sentinelMint talos_bronze_sentinelInit 2 (2 * talos_bronze_sentinelUnitCostWei)).isSome = true := by decide
example : talos_bronze_sentinelMint { talos_bronze_sentinelInit with locked := 2 } 1 talos_bronze_sentinelUnitCostWei = none := by decide
example : talos_bronze_sentinelAcceptOwner talos_bronze_sentinelInit 0 = none := by decide
end LeanVerify
