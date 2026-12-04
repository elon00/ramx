-- Grounded in ramx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ramxUnitCostWei : Nat := 1
def ramxMaxCap : Nat := 10000
def ramxDecimals : Nat := 9
inductive RamxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
