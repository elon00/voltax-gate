-- Grounded in voltax-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voltax_gateUnitCostWei : Nat := 100000
def voltax_gateMaxCap : Nat := 10000
def voltax_gateDecimals : Nat := 18
inductive VoltaxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
