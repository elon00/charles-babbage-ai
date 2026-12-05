import LeanVerify.Correctness
namespace LeanVerify
def charles_babbage_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (charles_babbage_aiDisburse charles_babbage_aiInitReserve 7 200).isSome = true := by decide
example : charles_babbage_aiDisburse charles_babbage_aiInitReserve 9 200 = none := by decide
example : charles_babbage_aiDisburse charles_babbage_aiInitReserve 7 600 = none := by decide
end LeanVerify
