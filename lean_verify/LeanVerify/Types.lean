-- Grounded in raid (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def raidUnitCostWei : Nat := 1
def raidMaxCap : Nat := 10000
def raidDecimals : Nat := 9
inductive RaidErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
