-- Grounded in nodex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nodexUnitCostWei : Nat := 1
def nodexMaxCap : Nat := 10000
def nodexDecimals : Nat := 9
inductive NodexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
