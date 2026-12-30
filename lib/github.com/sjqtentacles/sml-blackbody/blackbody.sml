structure Blackbody :> BLACKBODY =
struct
  val h     = 6.62607015e~34
  val c     = 2.99792458e8
  val kB    = 1.380649e~23
  val sigma = 5.670374419e~8
  val wienB = 2.897771955e~3

  (* exp x - 1 without cancellation: Taylor series where exp x is close to 1
     (the first dropped term is below 2e-13 relative at |x| = 0.01). *)
  fun expm1 x =
    if Real.abs x < 0.01 then
      x * (1.0 + x / 2.0 * (1.0 + x / 3.0 * (1.0 + x / 4.0 * (1.0 + x / 5.0))))
    else Math.exp x - 1.0

  fun planckRadiance {wavelengthM=lam, tempK=T} =
    let
      val x = h * c / (lam * kB * T)
      val lam5 = Math.pow (lam, 5.0)
    in
      if x > 700.0 then
        (* exp x nears overflow and the -1 is negligible; apply exp (~x) in two
           halves so neither factor leaves the normal range first *)
        let val half = Math.exp (~x / 2.0)
        in 2.0 * h * c * c * half / lam5 * half end
      else 2.0 * h * c * c / (lam5 * expm1 x)
    end

  fun wienPeakWavelength T = wienB / T

  (* Peak frequency: nu_max = 2.821439372 * kB * T / h *)
  fun wienPeakFreq T = 2.821439372 * kB * T / h

  fun stefanBoltzmann T = sigma * T * T * T * T

  fun cctToXY T =
    let
      val x =
        if T >= 1667.0 andalso T <= 4000.0 then
          ~0.2661239e9 / (T*T*T) - 0.2343580e6 / (T*T)
          + 0.8776956e3 / T + 0.179910
        else if T > 4000.0 andalso T <= 25000.0 then
          ~3.0258469e9 / (T*T*T) + 2.1070379e6 / (T*T)
          + 0.2226347e3 / T + 0.240390
        else 0.0
      val y =
        if T >= 1667.0 andalso T <= 2222.0 then
          ~1.1063814 * x*x*x - 1.34811020 * x*x + 2.18555832 * x - 0.20219683
        else if T > 2222.0 andalso T <= 4000.0 then
          ~0.9549476 * x*x*x - 1.37418593 * x*x + 2.09137015 * x - 0.16748867
        else if T > 4000.0 andalso T <= 25000.0 then
          3.0817580 * x*x*x - 5.87338670 * x*x + 3.75112997 * x - 0.37001483
        else 0.0
    in {x=x, y=y} end
end
