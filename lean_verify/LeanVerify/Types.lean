-- Grounded in ropen (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ropenUnitCostWei : Nat := 1
def ropenMaxCap : Nat := 10000
def ropenDecimals : Nat := 9
inductive RopenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
