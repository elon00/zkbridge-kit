-- Grounded in zkbridge-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkbridge_kitUnitCostWei : Nat := 100000
def zkbridge_kitMaxCap : Nat := 10000
def zkbridge_kitDecimals : Nat := 18
inductive ZkbridgeKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
