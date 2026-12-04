import LeanVerify.Invariants
namespace LeanVerify
theorem diadem_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : diademMint st amt val = none := by
  simp [diademMint, hLock]

theorem diadem_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * diademUnitCostWei) : diademMint st amt val = none := by
  unfold diademMint
  simp [Nat.not_le_of_lt hUnder]

theorem diadem_zero_owner_rejected (st : ContractState) :
    diademAcceptOwner st 0 = none := by
  simp [diademAcceptOwner]
end LeanVerify
