-- Grounded in lexicon-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lexicon_gateUnitCostWei : Nat := 100000
def lexicon_gateMaxCap : Nat := 10000
def lexicon_gateDecimals : Nat := 18
inductive LexiconGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
