import LeanVerify.Invariants
namespace LeanVerify
theorem spacetime_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spacetimeMint st amt val = none := by
  simp [spacetimeMint, hLock]

theorem spacetime_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spacetimeUnitCostWei) : spacetimeMint st amt val = none := by
  unfold spacetimeMint
  simp [Nat.not_le_of_lt hUnder]

theorem spacetime_zero_owner_rejected (st : ContractState) :
    spacetimeAcceptOwner st 0 = none := by
  simp [spacetimeAcceptOwner]
end LeanVerify
