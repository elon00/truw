import LeanVerify.Invariants
namespace LeanVerify
theorem truw_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : truwMint st amt val = none := by
  simp [truwMint, hLock]

theorem truw_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * truwUnitCostWei) : truwMint st amt val = none := by
  unfold truwMint
  simp [Nat.not_le_of_lt hUnder]

theorem truw_zero_owner_rejected (st : ContractState) :
    truwAcceptOwner st 0 = none := by
  simp [truwAcceptOwner]
end LeanVerify
