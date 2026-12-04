-- Grounded in mystic (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mysticUnitCostWei : Nat := 1
def mysticMaxCap : Nat := 10000
def mysticDecimals : Nat := 9
inductive MysticErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
