-- Grounded in humanity-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def humanity_kitUnitCostWei : Nat := 100000
def humanity_kitMaxCap : Nat := 10000
def humanity_kitDecimals : Nat := 18
inductive HumanityKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
