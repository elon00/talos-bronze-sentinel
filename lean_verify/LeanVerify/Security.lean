import LeanVerify.Invariants
namespace LeanVerify
theorem talos_bronze_sentinel_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : talos_bronze_sentinelMint st amt val = none := by
  simp [talos_bronze_sentinelMint, hLock]

theorem talos_bronze_sentinel_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * talos_bronze_sentinelUnitCostWei) : talos_bronze_sentinelMint st amt val = none := by
  unfold talos_bronze_sentinelMint
  simp [Nat.not_le_of_lt hUnder]

theorem talos_bronze_sentinel_zero_owner_rejected (st : ContractState) :
    talos_bronze_sentinelAcceptOwner st 0 = none := by
  simp [talos_bronze_sentinelAcceptOwner]
end LeanVerify
