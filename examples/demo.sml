(* demo.sml - blackbody radiation at the Sun's surface: the five physical
   constants, Planck spectral radiance at 500nm, Wien's displacement law
   (peak wavelength and frequency), total emitted power via Stefan-Boltzmann,
   and the D65 illuminant's CIE 1931 xy chromaticity. Deterministic:
   identical output on every run and both compilers. *)

structure B = Blackbody

fun normZero r = if Real.== (r, 0.0) then 0.0 else r
fun sci r = Real.fmt (StringCvt.SCI (SOME 6)) (normZero r)
fun fix r = Real.fmt (StringCvt.FIX (SOME 3)) (normZero r)

val () = print "Physical constants:\n"
val () = print ("  h     = " ^ sci B.h ^ " J*s\n")
val () = print ("  c     = " ^ sci B.c ^ " m/s\n")
val () = print ("  kB    = " ^ sci B.kB ^ " J/K\n")
val () = print ("  sigma = " ^ sci B.sigma ^ " W/(m^2 K^4)\n")
val () = print ("  wienB = " ^ sci B.wienB ^ " m*K\n")

val () = print "\nSolar surface approximation at 5778 K:\n"
val radiance = B.planckRadiance {wavelengthM = 500.0e~9, tempK = 5778.0}
val () = print ("  planckRadiance at 500nm = " ^ sci radiance ^ " W/(m^2 sr m)\n")

val peakWavelengthNm = B.wienPeakWavelength 5778.0 * 1.0e9
val peakFreq = B.wienPeakFreq 5778.0
val () = print ("  Wien peak wavelength    = " ^ fix peakWavelengthNm ^ " nm\n")
val () = print ("  Wien peak frequency     = " ^ sci peakFreq ^ " Hz\n")

val totalPower = B.stefanBoltzmann 5778.0
val () = print ("  Stefan-Boltzmann power  = " ^ sci totalPower ^ " W/m^2\n")

val () = print "\nD65 illuminant (6504 K) CIE 1931 chromaticity:\n"
val d65 = B.cctToXY 6504.0
val () = print ("  x = " ^ fix (#x d65) ^ "\n")
val () = print ("  y = " ^ fix (#y d65) ^ "\n")
