import LeanVerify.Correctness
namespace LeanVerify
def raidInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (raidMint raidInit 2 (2 * raidUnitCostWei)).isSome = true := by decide
example : raidMint { raidInit with locked := 2 } 1 raidUnitCostWei = none := by decide
example : raidAcceptOwner raidInit 0 = none := by decide
end LeanVerify
