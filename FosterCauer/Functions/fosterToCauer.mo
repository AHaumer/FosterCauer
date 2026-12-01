within FosterCauer.Functions;
function fosterToCauer
  "Transforms Foster RC network parameters to Cauer RC network parameters"
  extends Modelica.Icons.Function;
  input Real Rf[:] "Vector of Foster resistances [Ohm or K/W]";
  input Real Cf[:] "Vector of Foster capacitances [C or J/K]";
  output Real Rc[size(Rf, 1)] "Vector of Cauer series resistances [Ohm or K/W]";
  output Real Cc[size(Rf, 1)] "Vector of Cauer shunt capacitances [C or J/K]";

protected
  // Note: size(Rf, 1) is used directly instead of declaring a constant n
  Real num[size(Rf, 1)]
    "Numerator polynomial coefficients of Z(s) in descending powers of s";
  Real den[size(Rf, 1) + 1]
    "Denominator polynomial coefficients of Z(s) in descending powers of s";
  Real rem[size(Rf, 1) + 1]
    "Working array for polynomial remainder during Euclidean division";
  Real temp_poly[size(Rf, 1) + 1]
    "Temporary array for polynomial multiplication";
  Real tau_i
    "Time constant of the i-th Foster element";
  Real k_i
    "Gain factor (1 / Cf[i]) of the i-th Foster element";
  Integer deg_den
    "Current active degree of the denominator polynomial";
  Integer deg_num
    "Current active degree of the numerator polynomial";

algorithm
  assert(size(Rf, 1) == size(Cf, 1),
    "Input vectors Rf and Cf must have the exact same length.");
  assert(size(Rf, 1) > 0,
    "Input vectors must contain at least one RC element.");

  // -------------------------------------------------------------------------
  // Step 1: Construct the rational driving-point impedance Z(s) = Num(s)/Den(s)
  // -------------------------------------------------------------------------
  // Z(s) = sum_{i=1}^{N} (1 / Cf[i]) / (s + 1 / (Rf[i] * Cf[i]))
  // Polynomials are stored in descending powers of s:
  // den[1]*s^N + den[2]*s^(N-1) + ... + den[N+1]
  // num[1]*s^(N-1) + num[2]*s^(N-2) + ... + num[N]

  num := zeros(size(Rf, 1));
  den := zeros(size(Rf, 1) + 1);
  den[1] := 1.0;

  for i in 1:size(Rf, 1) loop
    assert(Rf[i] > 0 and Cf[i] > 0,
      "All resistances and capacitances must be strictly positive.");

    tau_i := Rf[i] * Cf[i];
    k_i := 1.0 / Cf[i];

    // Multiply existing numerator by (s + 1/tau_i) and add k_i * existing denominator
    temp_poly := zeros(size(Rf, 1) + 1);
    for j in 1:i loop
      // Contribution from s * Num_old(s) + k_i * Den_old(s)
      temp_poly[j] := num[j] + k_i * den[j];
    end for;
    for j in 1:(i - 1) loop
      // Contribution from (1/tau_i) * Num_old(s)
      temp_poly[j + 1] := temp_poly[j + 1] + num[j] / tau_i;
    end for;

    // Copy updated numerator back
    for j in 1:i loop
      num[j] := temp_poly[j];
    end for;

    // Multiply denominator by (s + 1/tau_i)
    for j in i:-1:1 loop
      den[j + 1] := den[j + 1] + den[j] / tau_i;
    end for;
  end for;

  // -------------------------------------------------------------------------
  // Step 2: Continued Fraction Expansion (Cauer I Form)
  // -------------------------------------------------------------------------
  // Extract shunt capacitances Cc[i] (from admittance Y(s) = Den(s)/Num(s))
  // and series resistances Rc[i] (from remainder impedance) iteratively.

  for i in 1:size(Rf, 1) loop
    deg_den := size(Rf, 1) - i + 1;
    deg_num := size(Rf, 1) - i;

    // 2a. Extract shunt capacitance Cc[i] to ground (located before Rc[i])
    // Leading term of Y(s) = Den(s) / Num(s) is (den[1] / num[1]) * s = Cc[i] * s
    Cc[i] := den[1] / num[1];

    // Subtract Cc[i] * s * Num(s) from Den(s) to get the remainder denominator
    rem := zeros(size(Rf, 1) + 1);
    for j in 1:(deg_num + 1) loop
      rem[j] := den[j] - Cc[i] * num[j];
    end for;
    rem[deg_den + 1] := den[deg_den + 1];

    // Shift remainder coefficients left by 1 (since highest power of s cancels out)
    for j in 1:deg_den loop
      den[j] := rem[j + 1];
    end for;
    den[deg_den + 1] := 0.0;

    // 2b. Extract series resistance Rc[i]
    // Leading term of remaining impedance Z_rem(s) = Num(s) / Den_new(s) is num[1] / den[1]
    Rc[i] := num[1] / den[1];

    // Subtract Rc[i] * Den_new(s) from Num(s) to get the next numerator
    for j in 1:(deg_num + 1) loop
      num[j] := num[j] - Rc[i] * den[j];
    end for;

    // Shift numerator coefficients left by 1 (since highest power of s cancels out)
    for j in 1:deg_num loop
      num[j] := num[j + 1];
    end for;
    num[deg_num + 1] := 0.0;
  end for;
  annotation (
    Documentation(info="<html>
<h4>Overview</h4>
<p>
This function converts the parameters of a <b>Foster RC network</b> (series connection of parallel RC-blocks) into an equivalent <b>Cauer RC network</b> (ladder network) that exhibits the exact same driving-point impedance <i>Z(s)</i> at the input port.
</p>
<p>
While the function uses thermal SI units (<code>K/W</code> and <code>J/K</code>) in its interface, the mathematical transformation is identical for electrical networks (<code>Ohm</code> and <code>F</code>) due to the electro-thermal analogy.
</p>

<h4>Network Topology (Capacitors Before Resistors)</h4>
<p>
The resulting Cauer ladder starts with a shunt capacitance connected to ground at the input node, followed by a series resistance. For <i>N</i> stages, the topology is arranged from input (left) to ground/termination (right) as follows:
</p>
<pre>
Input o---+---[ Rc[1] ]---+---[ Rc[2] ]---+--- ... ---+---[ Rc[N] ]---o Ground / Ref

          |               |               |           |
        [Cc[1]]         [Cc[2]]         [Cc[3]]     [Cc[N]]

          |               |               |           |
Ground o--+---------------+---------------+--- ... ---+---------------o Ground
</pre>

<h4>Mathematical Method</h4>
<ol>
  <li><b>Rational Impedance Construction:</b> The Foster network impedance is expressed as a sum of first-order partial fractions:
  <br><code>Z(s) = &Sigma; (1 / Cf[i]) / (s + 1 / (Rf[i] * Cf[i]))</code><br>
  These fractions are combined over a common denominator to form a single rational function <code>Z(s) = Num(s) / Den(s)</code>, where <code>deg(Num) = N - 1</code> and <code>deg(Den) = N</code>.</li>
  <li><b>Cauer I Continued Fraction Expansion:</b> By applying Euclidean polynomial division repeatedly at infinity (<code>s &rarr; &infin;</code>):
  <ul>
    <li>Dividing the leading term of the admittance <code>Y(s) = Den(s) / Num(s)</code> yields the shunt capacitance <code>Cc[i] * s</code>.</li>
    <li>Dividing the leading term of the remaining impedance yields the series resistance <code>Rc[i]</code>.</li>
  </ul>
  </li>
</ol>

<h4>Numerical Considerations</h4>
<p>
Polynomial root-finding and coefficient expansion can become ill-conditioned for high-order networks (typically <i>N</i> &gt; 8) or when Foster time constants span many orders of magnitude. For standard thermal/electrical models (<i>N</i> &le; 6), standard 64-bit floating-point precision is well-suited.
</p>
</html>"));
end fosterToCauer;
