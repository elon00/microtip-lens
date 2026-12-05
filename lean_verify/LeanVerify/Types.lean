-- Grounded in microtip-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def microtip_lensUnitCostWei : Nat := 100000
def microtip_lensMaxCap : Nat := 10000
def microtip_lensDecimals : Nat := 18
inductive MicrotipLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
