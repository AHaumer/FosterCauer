within FosterCauer.Functions;
function cauerToFoster
  "Convert Cauer RC-network parameters to equivalent Foster I RC-network parameters"
  extends Modelica.Icons.Function;
  import Modelica.Math.Matrices.eigenValues;
  import Modelica.Math.Vectors.sort;
  import FosterCauer.Types.Sorting;

  input Real Rc[:] "Cauer resistances [Ohm or K/W]";
  input Real Cc[size(Rc, 1)] "Cauer shunt capacitances [F or J/K]";
  input Sorting sorting = Sorting.None "Sort Foster stages by time constant tau = R*C";

  output Real Rf[size(Rc, 1)] "Foster I resistances [Ohm or K/W]";
  output Real Cf[size(Rc, 1)] "Foster I capacitances [F or J/K]";

protected
  Integer n = size(Rc, 1) "Order of the RC network";
  Real M[n, n] =  zeros(n, n) "Symmetric tridiagonal system matrix C^(-1/2)*G*C^(-1/2)";
  Real eval[n, 2] "Eigenvalues (real and imaginary parts)";
  Real evec[n, n] "Right eigenvectors";
  Real lambda[n] "Real eigenvalues (inverse Foster time constants)";
  Real r_k[n] "Partial fraction residues of driving-point impedance Z(s)";
  Real tau[n] "Foster time constants Rf * Cf";
  Integer idx[n] "Sorting index vector";
  Real g_left "Conductance to previous node";
  Real g_right "Conductance to next node";
  Real off_diag "Off-diagonal matrix entry";
  Real norm_v "Euclidean norm of eigenvector";

algorithm
  assert(n >= 1, "Input vectors must contain at least 1 element.");
  for i in 1:n loop
    assert(Rc[i] > 0, "All Cauer resistances must be strictly positive.");
    assert(Cc[i] > 0, "All Cauer capacitances must be strictly positive.");
  end for;

  // 1. Assemble the symmetric tridiagonal matrix M = C^(-1/2) * G * C^(-1/2)
  for i in 1:n loop
    g_left := if i > 1 then 1.0 / Rc[i - 1] else 0.0;
    g_right := 1.0 / Rc[i];
    M[i, i] := (g_left + g_right) / Cc[i];

    if i > 1 then
      off_diag := -g_left / sqrt(Cc[i - 1] * Cc[i]);
      M[i, i - 1] := off_diag;
      M[i - 1, i] := off_diag;
    end if;
  end for;

  // 2. Compute eigenvalues and eigenvectors of the real symmetric matrix M
  (eval, evec) := eigenValues(M);

  // 3. Extract poles and residues to compute Foster R and C values
  for k in 1:n loop
    lambda[k] := eval[k, 1];
    assert(lambda[k] > 0, "Encountered non-positive eigenvalue; check input parameters.");

    // Normalize eigenvector to unit Euclidean norm
    norm_v := sqrt(sum(evec[j, k]^2 for j in 1:n));
    r_k[k] := (evec[1, k] / norm_v)^2 / Cc[1];

    Cf[k] := 1.0 / r_k[k];
    Rf[k] := r_k[k] / lambda[k];
    tau[k] := 1.0 / lambda[k];
  end for;

  // 4. Optionally sort Foster stages by ascending time constant
  if sorting<>Sorting.None and n > 1 then
    (tau, idx) := sort(tau, sorting==Sorting.Ascending);
    Rf := Rf[idx];
    Cf := Cf[idx];
  end if;

annotation (
  Documentation(info="<html>
<h4>Description</h4>
<p>
This function transforms a 1D <b>Cauer RC ladder network</b> of order <i>n</i> into an
equivalent <b>Foster I RC network</b> (series connection of <i>n</i> parallel RC stages)
having the exact same driving-point impedance <i>Z(s)</i>.
</p>

<h4>Network Topologies</h4>
<ul>
  <li><b>Cauer Input Topology:</b> Shunt capacitance <code>Cc[1]</code> at the input node (port 1),
      followed by series resistance <code>Rc[1]</code>, shunt capacitance <code>Cc[2]</code>,
      and ending with series resistance <code>Rc[n]</code> connected to a prescribed potential
      (reference voltage or fixed temperature).</li>
  <li><b>Foster I Output Topology:</b> Series chain of <i>n</i> parallel <code>(Rf[k], Cf[k])</code>
      blocks between the input node and the prescribed potential.</li>
</ul>

<h4>Mathematical Method</h4>
<p>
The nodal state equations of the Cauer ladder with grounded/prescribed right end are:
</p>
<pre>
<b>C</b> * d<b>v</b>/dt = -<b>G</b> * <b>v</b> + <b>e</b><sub>1</sub> * i<sub>in</sub>
</pre>
<p>
where <b>C</b> = diag(C<sub>1</sub>, ..., C<sub>n</sub>) is the capacitance matrix, <b>G</b> is the tridiagonal
conductance matrix, and <b>e</b><sub>1</sub> = [1, 0, ..., 0]<sup>T</sup>. Applying the similarity transformation
<b>M</b> = <b>C</b><sup>-1/2</sup> <b>G</b> <b>C</b><sup>-1/2</sup> yields a real symmetric positive-definite tridiagonal matrix.
</p>
<p>
From the orthogonal eigendecomposition <b>M</b> = <b>Q</b> <b>&Lambda;</b> <b>Q</b><sup>T</sup>, the driving-point
impedance expands directly into partial fractions:
</p>
<pre>
Z(s) = &Sigma;<sub>k=1..n</sub> r<sub>k</sub> / (s + &lambda;<sub>k</sub>),   with   r<sub>k</sub> = Q<sub>1,k</sub><sup>2</sup> / C<sub>1</sub>
</pre>
<p>
Comparing terms with the Foster I impedance Z(s) = &Sigma;<sub>k=1..n</sub> (1/Cf<sub>k</sub>) / (s + 1/(Rf<sub>k</sub> Cf<sub>k</sub>))
gives:
</p>
<ul>
  <li><code>Cf[k] = 1 / r_k</code></li>
  <li><code>Rf[k] = r_k / lambda_k</code></li>
  <li><code>tau[k] = Rf[k] * Cf[k] = 1 / lambda_k</code></li>
</ul>
</html>"));
end cauerToFoster;
