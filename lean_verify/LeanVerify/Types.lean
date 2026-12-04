-- Grounded in elox (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eloxUnitCostWei : Nat := 100000
def eloxMaxCap : Nat := 10000
def eloxDecimals : Nat := 18
inductive EloxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
