-- Grounded in talos-bronze-sentinel (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def talos_bronze_sentinelUnitCostWei : Nat := 100000
def talos_bronze_sentinelMaxCap : Nat := 10000
def talos_bronze_sentinelDecimals : Nat := 18
inductive TalosBronzeSentinelErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
