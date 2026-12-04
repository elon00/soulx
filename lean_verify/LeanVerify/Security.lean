import LeanVerify.Invariants
namespace LeanVerify
theorem soulx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : soulxMint st amt val = none := by
  simp [soulxMint, hLock]

theorem soulx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * soulxUnitCostWei) : soulxMint st amt val = none := by
  unfold soulxMint
  simp [Nat.not_le_of_lt hUnder]

theorem soulx_zero_owner_rejected (st : ContractState) :
    soulxAcceptOwner st 0 = none := by
  simp [soulxAcceptOwner]
end LeanVerify
