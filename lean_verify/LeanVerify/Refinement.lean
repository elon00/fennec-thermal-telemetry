import LeanVerify.Correctness
namespace LeanVerify
def fennec_thermal_telemetryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fennec_thermal_telemetryMint fennec_thermal_telemetryInit 2 (2 * fennec_thermal_telemetryUnitCostWei)).isSome = true := by decide
example : fennec_thermal_telemetryMint { fennec_thermal_telemetryInit with locked := 2 } 1 fennec_thermal_telemetryUnitCostWei = none := by decide
example : fennec_thermal_telemetryAcceptOwner fennec_thermal_telemetryInit 0 = none := by decide
end LeanVerify
