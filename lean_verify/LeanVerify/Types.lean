-- Grounded in fennec-thermal-telemetry (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fennec_thermal_telemetryUnitCostWei : Nat := 100000
def fennec_thermal_telemetryMaxCap : Nat := 10000
def fennec_thermal_telemetryDecimals : Nat := 18
inductive FennecThermalTelemetryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
