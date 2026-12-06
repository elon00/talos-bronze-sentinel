import LeanVerify.State
namespace LeanVerify
def talos_bronze_sentinelMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * talos_bronze_sentinelUnitCostWei then none
  else if st.totalSupply + amount > talos_bronze_sentinelMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def talos_bronze_sentinelAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
