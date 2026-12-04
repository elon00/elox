import LeanVerify.Invariants
namespace LeanVerify
theorem elox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eloxMint st amt val = none := by
  simp [eloxMint, hLock]

theorem elox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eloxUnitCostWei) : eloxMint st amt val = none := by
  unfold eloxMint
  simp [Nat.not_le_of_lt hUnder]

theorem elox_zero_owner_rejected (st : ContractState) :
    eloxAcceptOwner st 0 = none := by
  simp [eloxAcceptOwner]
end LeanVerify
