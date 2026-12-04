import LeanVerify.Security
namespace LeanVerify
theorem chadx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : chadxMint st amt val = some st') :
    st'.totalSupply <= chadxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold chadxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem chadx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : chadxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold chadxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
