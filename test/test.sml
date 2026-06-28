structure Tests =
struct
  open Harness
  fun close name e a eps = check name (Real.abs (e - a) <= eps)

  fun run () =
  let
    val () = section "wienPeakWavelength"
    val lambdaPeak = Blackbody.wienPeakWavelength 5778.0
    val () = close "wien peak 5778K ~ 501.5 nm" 501.5e~9 lambdaPeak 2e~9

    val () = section "stefanBoltzmann"
    val sb = Blackbody.stefanBoltzmann 5778.0
    val () = close "stefanBoltzmann 5778K ~ 6.32e7" 6.32e7 sb 1e5

    val () = section "planckRadiance ordering"
    val b400 = Blackbody.planckRadiance {wavelengthM=400e~9, tempK=5778.0}
    val b500 = Blackbody.planckRadiance {wavelengthM=500e~9, tempK=5778.0}
    val b700 = Blackbody.planckRadiance {wavelengthM=700e~9, tempK=5778.0}
    val () = check "planck: b500 > b400 for 5778K" (b500 > b400)
    val () = check "planck: b500 > b700 for 5778K" (b500 > b700)
    val () = check "planckRadiance 500nm isFinite" (Real.isFinite b500)

    val () = section "cctToXY"
    val {x=cx, y=cy} = Blackbody.cctToXY 6504.0
    val () = close "cct 6504K x ~ 0.313" 0.313 cx 0.01
    val () = close "cct 6504K y ~ 0.323" 0.323 cy 0.01

    val () = section "wienPeakFreq"
    val nuPeak = Blackbody.wienPeakFreq 5778.0
    (* nu_peak ~ c / lambda_peak *)
    val nuFromLambda = Blackbody.c / lambdaPeak
    (* They differ because frequency and wavelength peaks are at different spots;
       just check frequency is in the right ballpark (within 50%) *)
    val () = check "wienPeakFreq 5778K is positive" (nuPeak > 0.0)
    val () = check "wienPeakFreq and nuFromLambda same order" 
               (nuPeak / nuFromLambda > 0.5 andalso nuPeak / nuFromLambda < 2.0)

    val () = section "stefanBoltzmann 300K isFinite"
    val () = check "stefanBoltzmann 300K isFinite" (Real.isFinite (Blackbody.stefanBoltzmann 300.0))

  in Harness.run () end
end
