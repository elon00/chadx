-- Grounded in chadx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chadxUnitCostWei : Nat := 1
def chadxMaxCap : Nat := 10000
def chadxDecimals : Nat := 9
inductive ChadxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
