-- Grounded in groat (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def groatUnitCostWei : Nat := 1
def groatMaxCap : Nat := 10000
def groatDecimals : Nat := 9
inductive GroatErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
