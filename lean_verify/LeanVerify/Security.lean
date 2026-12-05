import LeanVerify.Invariants
namespace LeanVerify
theorem microtip_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : microtip_lensMint st amt val = none := by
  simp [microtip_lensMint, hLock]

theorem microtip_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * microtip_lensUnitCostWei) : microtip_lensMint st amt val = none := by
  unfold microtip_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem microtip_lens_zero_owner_rejected (st : ContractState) :
    microtip_lensAcceptOwner st 0 = none := by
  simp [microtip_lensAcceptOwner]
end LeanVerify
