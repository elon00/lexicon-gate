import LeanVerify.Correctness
namespace LeanVerify
def lexicon_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lexicon_gateMint lexicon_gateInit 2 (2 * lexicon_gateUnitCostWei)).isSome = true := by decide
example : lexicon_gateMint { lexicon_gateInit with locked := 2 } 1 lexicon_gateUnitCostWei = none := by decide
example : lexicon_gateAcceptOwner lexicon_gateInit 0 = none := by decide
end LeanVerify
