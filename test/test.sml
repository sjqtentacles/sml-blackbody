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

    (* Expected values: Planck's law with the library's own constants, evaluated
       in 40-digit decimal arithmetic. *)
    val () = section "planckRadiance accuracy"
    fun planck name lam T e =
      let val a = Blackbody.planckRadiance {wavelengthM=lam, tempK=T}
      in check name (a > 0.0 andalso Real.isFinite a
                     andalso Real.abs (a / e - 1.0) <= 1e~9) end
    val () = planck "x = 1.4e-12 (Rayleigh-Jeans)" 1.0e3 1.0e7 8.278163146899e~20
    val () = planck "x = 1.4e-17 (exp x rounds to 1)" 1.0e6 1.0e9 8.278163146905e~30
    val () = planck "x just below 0.01" 1.0 1.44 1.186110195203e~14
    val () = planck "x just above 0.01" 1.0 1.43 1.177832101405e~14
    val () = planck "x = 4.98 (visible)" 500e~9 5778.0 2.637566986661e13
    val () = planck "x just below 700" 1.0e~7 206.0 5.614318512680e~285
    val () = planck "x just above 700" 1.0e~7 205.0 1.860608274628e~286
    val () = planck "x = 719 (exp x overflows)" 1.0e~7 200.0 4.461677095938e~294
    val () = check "T = 0 radiates nothing"
               (Real.== (Blackbody.planckRadiance {wavelengthM=1.0, tempK=0.0}, 0.0))

  in Harness.run () end
end
