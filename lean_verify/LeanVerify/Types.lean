-- Grounded in prism (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def prismUnitCostWei : Nat := 100000
def prismMaxCap : Nat := 10000
def prismDecimals : Nat := 18
inductive PrismErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
