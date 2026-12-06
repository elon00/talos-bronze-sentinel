import LeanVerify.Security
namespace LeanVerify
theorem talos_bronze_sentinel_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : talos_bronze_sentinelMint st amt val = some st') :
    st'.totalSupply <= talos_bronze_sentinelMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold talos_bronze_sentinelMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem talos_bronze_sentinel_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : talos_bronze_sentinelMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold talos_bronze_sentinelMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
