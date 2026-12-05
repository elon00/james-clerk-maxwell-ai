import LeanVerify.Invariants
namespace LeanVerify
theorem james_clerk_maxwell_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : james_clerk_maxwell_aiMint st amt val = none := by
  simp [james_clerk_maxwell_aiMint, hLock]

theorem james_clerk_maxwell_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * james_clerk_maxwell_aiUnitCostWei) : james_clerk_maxwell_aiMint st amt val = none := by
  unfold james_clerk_maxwell_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem james_clerk_maxwell_ai_zero_owner_rejected (st : ContractState) :
    james_clerk_maxwell_aiAcceptOwner st 0 = none := by
  simp [james_clerk_maxwell_aiAcceptOwner]
end LeanVerify
