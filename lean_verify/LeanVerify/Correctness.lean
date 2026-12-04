import LeanVerify.Security
namespace LeanVerify
theorem raid_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : raidMint st amt val = some st') :
    st'.totalSupply <= raidMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold raidMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem raid_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : raidMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold raidMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
