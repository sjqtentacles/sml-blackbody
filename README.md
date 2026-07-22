# sml-blackbody

[![CI](https://github.com/sjqtentacles/sml-blackbody/actions/workflows/ci.yml/badge.svg)](https://github.com/sjqtentacles/sml-blackbody/actions/workflows/ci.yml)

A zero-dependency Standard ML library for blackbody radiation calculations. Provides Planck spectral radiance, Wien displacement (wavelength and frequency), Stefan–Boltzmann total emitted power, and the Kim (2002) CIE 1931 xy chromaticity approximation for correlated color temperatures.

## API

| Function/Value | Description |
|---|---|
| `h : real` | Planck constant: 6.62607015×10⁻³⁴ J·s |
| `c : real` | Speed of light: 2.99792458×10⁸ m/s |
| `kB : real` | Boltzmann constant: 1.380649×10⁻²³ J/K |
| `sigma : real` | Stefan–Boltzmann constant: 5.670374419×10⁻⁸ W/(m²·K⁴) |
| `wienB : real` | Wien displacement constant: 2.897771955×10⁻³ m·K |
| `planckRadiance {wavelengthM, tempK}` | Spectral radiance Bλ in W/(m²·sr·m) |
| `wienPeakWavelength tempK` | Wavelength of peak emission (m) |
| `wienPeakFreq tempK` | Frequency of peak emission (Hz); note: peak frequency ≠ c/peak wavelength |
| `stefanBoltzmann tempK` | Total emitted power W/m² (hemispherical) |
| `cctToXY tempK` | CIE 1931 xy chromaticity `{x,y}` for CCT; Kim 2002 approximation, valid ~1667–25000 K |

## Usage example

```sml
(* Solar surface approximation at 5778 K *)
val lambda  = Blackbody.wienPeakWavelength 5778.0   (* ~501.5 nm *)
val power   = Blackbody.stefanBoltzmann 5778.0       (* ~6.32e7 W/m² *)
val {x, y}  = Blackbody.cctToXY 6504.0              (* D65 illuminant ~{0.313, 0.323} *)
val radiance = Blackbody.planckRadiance {wavelengthM=500e~9, tempK=5778.0}
```

## Example

`make example` builds and runs [`examples/demo.sml`](examples/demo.sml), which
prints the five physical constants, the Planck spectral radiance at 500nm and
Wien/Stefan-Boltzmann results for a 5778 K solar surface, and the CIE 1931 xy
chromaticity of the D65 illuminant (output is byte-identical under MLton and
Poly/ML):

```
Physical constants:
  h     = 6.626070E~34 J*s
  c     = 2.997925E8 m/s
  kB    = 1.380649E~23 J/K
  sigma = 5.670374E~8 W/(m^2 K^4)
  wienB = 2.897772E~3 m*K

Solar surface approximation at 5778 K:
  planckRadiance at 500nm = 2.637567E13 W/(m^2 sr m)
  Wien peak wavelength    = 501.518 nm
  Wien peak frequency     = 3.396843E14 Hz
  Stefan-Boltzmann power  = 6.320070E7 W/m^2

D65 illuminant (6504 K) CIE 1931 chromaticity:
  x = 0.313
  y = 0.324
```

## Scope and Limitations

- All functions assume ideal blackbody emission (emissivity = 1).
- `cctToXY` uses polynomial approximation; outside 1667–25000 K both `x` and `y` return 0.0.
- No photometric (luminous efficacy) conversions are included.

## Install / Build / Test

```
$ cd sml-blackbody
$ make all-tests
```
