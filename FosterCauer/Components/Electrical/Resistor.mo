within FosterCauer.Components.Electrical;
model Resistor "Ideal linear electrical resistor"
  parameter SI.Resistance R(start=1)
    "Resistance at temperature T_ref";
  parameter SI.Temperature T_ref=293.15 "Reference temperature";
  parameter SI.LinearTemperatureCoefficient alpha=0
    "Linear temperature coefficient of resistance";
  parameter SI.QuadraticTemperatureCoefficient beta=0
    "Quadratic temperature coefficient of resistance";
  extends Modelica.Electrical.Analog.Interfaces.OnePort;
  extends Modelica.Electrical.Analog.Interfaces.ConditionalHeatPort(T=T_ref);
  SI.Resistance R_actual "Actual resistance";
equation
  assert((1 + alpha*(T_heatPort - T_ref) + beta*(T_heatPort - T_ref)^2) >= Modelica.Constants.eps,
    "Temperature outside scope of model!");
  R_actual = R*(1 + alpha*(T_heatPort - T_ref) + beta*(T_heatPort - T_ref)^2);
  v = R_actual*i;
  LossPower = v*i;
  annotation (
    Documentation(info="<html>
<p>
The linear resistor connects the branch voltage <em>v</em> with the branch current <em>i</em> by <em>i*R = v</em>.
</p>
<p>
If parameter <code>alpha</code> and/or <code>beta</code> is &lt;&gt; 0, 
the resistance is multiplied by <code>(1 + alpha*(port.T - T_ref) + beta*(port.T - T_ref)^2)</code>.
</p>
</html>"),
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,
            100}}), graphics={
        Rectangle(
          extent={{-70,30},{70,-30}},
          lineColor={0,0,255},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(points={{-90,0},{-70,0}}, color={0,0,255}),
        Line(points={{70,0},{90,0}}, color={0,0,255}),
        Text(
          extent={{-150,-40},{150,-80}},
          textString="R=%R"),
        Line(
          visible=useHeatPort,
          points={{0,-100},{0,-30}},
          color={127,0,0},
          pattern=LinePattern.Dot),
        Text(
          extent={{-150,90},{150,50}},
          textString="%name",
          textColor={0,0,255})}));
end Resistor;
