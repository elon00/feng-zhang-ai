import LeanVerify.Correctness
namespace LeanVerify
def feng_zhang_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (feng_zhang_aiDisburse feng_zhang_aiInitReserve 7 200).isSome = true := by decide
example : feng_zhang_aiDisburse feng_zhang_aiInitReserve 9 200 = none := by decide
example : feng_zhang_aiDisburse feng_zhang_aiInitReserve 7 600 = none := by decide
end LeanVerify
