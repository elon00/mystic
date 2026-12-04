import LeanVerify.Invariants
namespace LeanVerify
theorem mystic_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mysticMint st amt val = none := by
  simp [mysticMint, hLock]

theorem mystic_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mysticUnitCostWei) : mysticMint st amt val = none := by
  unfold mysticMint
  simp [Nat.not_le_of_lt hUnder]

theorem mystic_zero_owner_rejected (st : ContractState) :
    mysticAcceptOwner st 0 = none := by
  simp [mysticAcceptOwner]
end LeanVerify
