-- Grounded in diadem (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def diademUnitCostWei : Nat := 1
def diademMaxCap : Nat := 10000
def diademDecimals : Nat := 9
inductive DiademErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
