within FosterCauer.Components.Thermal;
model Foster "FICTIONAL Series connected single Foster elements"
  extends FosterCauer.BaseComponents.BaseElement1D;
  parameter Integer N(final min=2)=2 "Degree of network";
  parameter SI.ThermalResistance Rf[N] "Foster resistances";
  parameter SI.HeatCapacity Cf[N] "Foster capacitances";
  output SI.TemperatureDifference sdT[N]=singleFoster.dT
    "Single temperature differences";
  parameter SI.TemperatureDifference dT0[N]=zeros(N)
    "Initial temperature differences"
    annotation(Dialog(group="Initialization"));
  parameter Boolean fixed[N]=fill(true, N)
    annotation(Dialog(group="Initialization"));
  SingleFoster singleFoster[N](Rf=Rf, Cf=Cf)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
equation
  for k in 1:N-1 loop
    connect(singleFoster[k].port_b,singleFoster[k + 1].port_a);
  end for;
  connect(port_a, singleFoster[1].port_a)
    annotation (Line(points={{-100,0},{-10,0}}, color={191,0,0}));
  connect(singleFoster[N].port_b, port_b)
    annotation (Line(points={{10,0},{100,0}}, color={191,0,0}));
  annotation (Icon(graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={238,46,47},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-140,150},{140,120}},
          textColor={28,108,200},
          textString="%name"),
        Rectangle(
          extent={{-30,70},{30,50}},
          lineColor={238,46,47},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-26,0},{26,0}},
          color={238,46,47},
          origin={10,0},
          rotation=90),
        Line(
          points={{-26,0},{26,0}},
          color={238,46,47},
          origin={-10,0},
          rotation=90),
        Line(points={{-30,60},{-40,60},{-40,0},{-10,0}}, color={238,46,47}),
        Line(points={{30,60},{40,60},{40,0},{10,0}}, color={238,46,47}),
        Line(points={{-40,30},{-100,30}}, color={238,46,47},
          pattern=LinePattern.Dash),
        Line(points={{100,30},{40,30}}, color={238,46,47},
          pattern=LinePattern.Dash)}), Documentation(info="<html>
<p>
This is a series connection of <code>N</code> <a href=\"modelica://FosterCauer.Components.Thermal.SingleFoster\">single Foster elements</a>.
Initialization can be done by the parameter <code>dT0[N]</code> (temperature differences).
</p>
<h4>WARNING</h4>
<p>
This is a fictional element not existent in reality, only for modeling!
</p>

</html>"));
end Foster;
