import LeanVerify.Invariants
namespace LeanVerify
theorem raid_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : raidMint st amt val = none := by
  simp [raidMint, hLock]

theorem raid_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * raidUnitCostWei) : raidMint st amt val = none := by
  unfold raidMint
  simp [Nat.not_le_of_lt hUnder]

theorem raid_zero_owner_rejected (st : ContractState) :
    raidAcceptOwner st 0 = none := by
  simp [raidAcceptOwner]
end LeanVerify
