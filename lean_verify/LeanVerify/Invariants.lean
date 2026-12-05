import LeanVerify.Transitions
namespace LeanVerify
def paul_berg_aiCurvePrice (supply : Nat) : Nat :=
  paul_berg_aiInitialPrice + paul_berg_aiSlope * supply
end LeanVerify
