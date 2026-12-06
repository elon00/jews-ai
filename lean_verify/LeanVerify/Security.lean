import LeanVerify.Invariants
namespace LeanVerify
theorem jews_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jews_aiMint st amt val = none := by
  simp [jews_aiMint, hLock]

theorem jews_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jews_aiUnitCostWei) : jews_aiMint st amt val = none := by
  unfold jews_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem jews_ai_zero_owner_rejected (st : ContractState) :
    jews_aiAcceptOwner st 0 = none := by
  simp [jews_aiAcceptOwner]
end LeanVerify
