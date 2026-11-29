module
import WaveSixBounds
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  for (n, _) in env.constants.toList do
    if let some i := env.getModuleIdxFor? n then
      let modName := env.allImportedModuleNames[i.toNat]!
      if !isPrivateName n && !n.isInternal then
        if [`WaveSixBounds, `WaveSixSignedBlock, `SignedProfileCore, `SignedProfileCount,
            `SignedContinuous, `SignedMeasured, `NearProfileCore, `NearProfileCount,
            `NearProfileCells, `NearWideDensity, `StepCells, `StepProfile, `BlockCertificate,
            `AsymptoticCertificate, `ClaimGeometryPinned, `RothBridge, `GridDensity, `IntegerWraps,
            `LayerGeometry, `LayerGeometryCore, `SixWidthsAngular, `SixWidthsNoUp,
            `SignedUpperExclusion].contains modName then
          liftIO <| IO.println s!"DECL {modName} {n}"
