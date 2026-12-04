-- Grounded in subscrip (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def subscripUnitCostWei : Nat := 100000
def subscripMaxCap : Nat := 10000
def subscripDecimals : Nat := 18
inductive SubscripErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
