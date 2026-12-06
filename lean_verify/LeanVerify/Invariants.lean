import LeanVerify.Transitions
namespace LeanVerify
def feng_zhang_aiCurvePrice (supply : Nat) : Nat :=
  feng_zhang_aiInitialPrice + feng_zhang_aiSlope * supply
end LeanVerify
