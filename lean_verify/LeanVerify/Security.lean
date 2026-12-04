import LeanVerify.Invariants
namespace LeanVerify
theorem prism_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : prismMint st amt val = none := by
  simp [prismMint, hLock]

theorem prism_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * prismUnitCostWei) : prismMint st amt val = none := by
  unfold prismMint
  simp [Nat.not_le_of_lt hUnder]

theorem prism_zero_owner_rejected (st : ContractState) :
    prismAcceptOwner st 0 = none := by
  simp [prismAcceptOwner]
end LeanVerify
