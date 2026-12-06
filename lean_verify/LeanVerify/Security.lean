import LeanVerify.Invariants
namespace LeanVerify
theorem fennec_thermal_telemetry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fennec_thermal_telemetryMint st amt val = none := by
  simp [fennec_thermal_telemetryMint, hLock]

theorem fennec_thermal_telemetry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fennec_thermal_telemetryUnitCostWei) : fennec_thermal_telemetryMint st amt val = none := by
  unfold fennec_thermal_telemetryMint
  simp [Nat.not_le_of_lt hUnder]

theorem fennec_thermal_telemetry_zero_owner_rejected (st : ContractState) :
    fennec_thermal_telemetryAcceptOwner st 0 = none := by
  simp [fennec_thermal_telemetryAcceptOwner]
end LeanVerify
