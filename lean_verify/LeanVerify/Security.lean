import LeanVerify.Invariants
namespace LeanVerify
theorem voltax_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voltax_gateMint st amt val = none := by
  simp [voltax_gateMint, hLock]

theorem voltax_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voltax_gateUnitCostWei) : voltax_gateMint st amt val = none := by
  unfold voltax_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem voltax_gate_zero_owner_rejected (st : ContractState) :
    voltax_gateAcceptOwner st 0 = none := by
  simp [voltax_gateAcceptOwner]
end LeanVerify
