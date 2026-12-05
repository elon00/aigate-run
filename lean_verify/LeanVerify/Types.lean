-- Grounded in aigate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aigate_runUnitCostWei : Nat := 100000
def aigate_runMaxCap : Nat := 10000
def aigate_runDecimals : Nat := 18
inductive AigateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
