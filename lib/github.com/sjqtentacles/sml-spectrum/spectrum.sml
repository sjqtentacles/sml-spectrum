structure Spectrum :> SPECTRUM =
struct
  val c       = 2.99792458e8
  val h       = 6.62607015e~34
  val eVJoule = 1.602176634e~19
  val rInf    = 1.0973731568e7
  val rH      = 1.0967758340e7

  fun wavelengthToFreq lam = c / lam
  fun freqToWavelength nu  = c / nu
  fun wavenumber lam       = 1.0 / lam

  fun photonEnergyJ lam    = h * c / lam
  fun photonEnergyEv lam   = photonEnergyJ lam / eVJoule

  fun dopplerClassical {restM, vMs} = restM * (1.0 + vMs / c)

  fun dopplerRelativistic {restM, beta} =
    if Real.abs beta >= 1.0 then raise Domain
    else restM * Math.sqrt ((1.0 + beta) / (1.0 - beta))

  fun redshiftFromWavelength {observed, rest} = (observed - rest) / rest

  (* For large z the first form is the same to the last digit, and does not
     divide infinity by infinity. *)
  fun velocityFromZ z =
    if Real.abs z > 1.0e9 then c * (1.0 - 2.0 / ((1.0 + z) * (1.0 + z) + 1.0))
    else c * (z*z + 2.0*z) / (z*z + 2.0*z + 2.0)

  fun rydberg {n1, n2} =
    if n1 < 1 orelse n2 <= n1 then raise Domain else
    let
      val n1r = Real.fromInt n1
      val n2r = Real.fromInt n2
      val invLam = rH * (1.0/(n1r*n1r) - 1.0/(n2r*n2r))
    in 1.0 / invLam end
end
