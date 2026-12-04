-- Grounded in spacetime (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spacetimeUnitCostWei : Nat := 100000
def spacetimeMaxCap : Nat := 10000
def spacetimeDecimals : Nat := 18
inductive SpacetimeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
