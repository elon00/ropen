import LeanVerify.Invariants
namespace LeanVerify
theorem ropen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ropenMint st amt val = none := by
  simp [ropenMint, hLock]

theorem ropen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ropenUnitCostWei) : ropenMint st amt val = none := by
  unfold ropenMint
  simp [Nat.not_le_of_lt hUnder]

theorem ropen_zero_owner_rejected (st : ContractState) :
    ropenAcceptOwner st 0 = none := by
  simp [ropenAcceptOwner]
end LeanVerify
