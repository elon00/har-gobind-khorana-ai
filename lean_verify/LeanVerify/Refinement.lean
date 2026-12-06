import LeanVerify.Correctness
namespace LeanVerify
def har_gobind_khorana_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (har_gobind_khorana_aiDisburse har_gobind_khorana_aiInitReserve 7 200).isSome = true := by decide
example : har_gobind_khorana_aiDisburse har_gobind_khorana_aiInitReserve 9 200 = none := by decide
example : har_gobind_khorana_aiDisburse har_gobind_khorana_aiInitReserve 7 600 = none := by decide
end LeanVerify
