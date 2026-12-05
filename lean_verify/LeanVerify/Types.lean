-- Grounded in truw (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def truwUnitCostWei : Nat := 1
def truwMaxCap : Nat := 10000
def truwDecimals : Nat := 9
inductive TruwErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
