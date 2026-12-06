import LeanVerify.Invariants
namespace LeanVerify
theorem lexicon_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lexicon_gateMint st amt val = none := by
  simp [lexicon_gateMint, hLock]

theorem lexicon_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lexicon_gateUnitCostWei) : lexicon_gateMint st amt val = none := by
  unfold lexicon_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem lexicon_gate_zero_owner_rejected (st : ContractState) :
    lexicon_gateAcceptOwner st 0 = none := by
  simp [lexicon_gateAcceptOwner]
end LeanVerify
