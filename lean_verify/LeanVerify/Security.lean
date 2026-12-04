import LeanVerify.Invariants
namespace LeanVerify
theorem ramx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ramxMint st amt val = none := by
  simp [ramxMint, hLock]

theorem ramx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ramxUnitCostWei) : ramxMint st amt val = none := by
  unfold ramxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ramx_zero_owner_rejected (st : ContractState) :
    ramxAcceptOwner st 0 = none := by
  simp [ramxAcceptOwner]
end LeanVerify
