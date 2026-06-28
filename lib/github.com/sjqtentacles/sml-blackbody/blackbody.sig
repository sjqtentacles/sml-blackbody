signature BLACKBODY =
sig
  (* Physical constants *)
  val h     : real   (* Planck: 6.62607015e-34 J*s *)
  val c     : real   (* Speed of light: 2.99792458e8 m/s *)
  val kB    : real   (* Boltzmann: 1.380649e-23 J/K *)
  val sigma : real   (* Stefan-Boltzmann: 5.670374419e-8 W/(m^2 K^4) *)
  val wienB : real   (* Wien displacement: 2.897771955e-3 m*K *)

  (* Planck spectral radiance: B_lambda (W/m^2/sr/m)
     wavelengthM: wavelength in meters; tempK: temperature in kelvin *)
  val planckRadiance : {wavelengthM:real, tempK:real} -> real

  (* Wien's displacement law: wavelength of peak emission in meters *)
  val wienPeakWavelength : real -> real

  (* Wien's displacement: peak frequency in Hz *)
  val wienPeakFreq : real -> real

  (* Stefan-Boltzmann total power emitted (W/m^2) *)
  val stefanBoltzmann : real -> real

  (* Correlated color temperature to CIE 1931 xy chromaticity on Planckian locus.
     Valid approximately 1667 K - 25000 K (Kim 2002 approximation). *)
  val cctToXY : real -> {x:real, y:real}
end
