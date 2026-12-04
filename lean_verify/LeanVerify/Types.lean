-- Grounded in patent (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def patentUnitCostWei : Nat := 1
def patentMaxCap : Nat := 10000
def patentDecimals : Nat := 9
inductive PatentErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
