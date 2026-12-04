import LeanVerify.Security
namespace LeanVerify
theorem nodex_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nodexMint st amt val = some st') :
    st'.totalSupply <= nodexMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nodexMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nodex_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nodexMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nodexMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
