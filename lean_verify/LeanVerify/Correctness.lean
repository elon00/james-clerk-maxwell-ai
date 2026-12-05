import LeanVerify.Security
namespace LeanVerify
theorem james_clerk_maxwell_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : james_clerk_maxwell_aiMint st amt val = some st') :
    st'.totalSupply <= james_clerk_maxwell_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold james_clerk_maxwell_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem james_clerk_maxwell_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : james_clerk_maxwell_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold james_clerk_maxwell_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
