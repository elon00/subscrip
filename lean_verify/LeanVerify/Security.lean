import LeanVerify.Invariants
namespace LeanVerify
theorem subscrip_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : subscripMint st amt val = none := by
  simp [subscripMint, hLock]

theorem subscrip_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * subscripUnitCostWei) : subscripMint st amt val = none := by
  unfold subscripMint
  simp [Nat.not_le_of_lt hUnder]

theorem subscrip_zero_owner_rejected (st : ContractState) :
    subscripAcceptOwner st 0 = none := by
  simp [subscripAcceptOwner]
end LeanVerify
