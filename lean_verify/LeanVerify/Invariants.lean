import LeanVerify.Transitions
namespace LeanVerify
def charles_babbage_aiCurvePrice (supply : Nat) : Nat :=
  charles_babbage_aiInitialPrice + charles_babbage_aiSlope * supply
end LeanVerify
