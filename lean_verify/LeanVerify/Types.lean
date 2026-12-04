-- Grounded in sharex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sharexUnitCostWei : Nat := 1
def sharexMaxCap : Nat := 10000
def sharexDecimals : Nat := 9
inductive SharexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
