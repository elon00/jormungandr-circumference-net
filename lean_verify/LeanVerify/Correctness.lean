import LeanVerify.Security
namespace LeanVerify
theorem jormungandr_circumference_net_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : jormungandr_circumference_netMint st amt val = some st') :
    st'.totalSupply <= jormungandr_circumference_netMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold jormungandr_circumference_netMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem jormungandr_circumference_net_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : jormungandr_circumference_netMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold jormungandr_circumference_netMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
