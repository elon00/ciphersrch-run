-- Grounded in ciphersrch-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ciphersrch_runUnitCostWei : Nat := 100000
def ciphersrch_runMaxCap : Nat := 10000
def ciphersrch_runDecimals : Nat := 18
inductive CiphersrchRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
