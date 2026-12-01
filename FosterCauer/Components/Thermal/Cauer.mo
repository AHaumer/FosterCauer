within FosterCauer.Components.Thermal;
model Cauer "Series connected single Cauer elements"
  extends FosterCauer.BaseComponents.BaseElement1D;
  parameter Integer N(final min=2)=2 "Degree of network";
  parameter SI.ThermalResistance Rc[N] "Cauer resistances";
  parameter SI.HeatCapacity Cc[N] "Cauer capacitances";
  output SI.Temperature T[N]=singleCauer.T "Temperatures of heat capacitors";
  parameter SI.Temperature T0[N]=fill(293.15, N) "Initial temperatures"
    annotation(Dialog(group="Initialization"));
  parameter Boolean fixed[N]=fill(true, N)
    annotation(Dialog(group="Initialization"));
  SingleCauer singleCauer[N](
    Rc=Rc,
    Cc=Cc,
    T(start=T0))
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
equation
  for k in 1:N-1 loop
    connect(singleCauer[k].port_b,singleCauer[k + 1].port_a);
  end for;
  connect(singleCauer[1].port_a, port_a)
    annotation (Line(points={{-10,0},{-100,0}}, color={191,0,0}));
  connect(singleCauer[N].port_b, port_b)
    annotation (Line(points={{10,0},{100,0}}, color={191,0,0}));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={238,46,47},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{0,10},{60,-10}},
          lineColor={238,46,47},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-60,-20},{-20,-60}},
          lineColor={238,46,47},
          fillColor={255,255,255},
          fillPattern=FillPattern.Sphere),
        Line(points={{0,0},{-40,0},{-40,-20}},
                                             color={238,46,47}),
        Line(points={{-40,0},{-100,0}}, color={238,46,47},
          pattern=LinePattern.Dash),
        Line(points={{60,0},{100,0}}, color={238,46,47},
          pattern=LinePattern.Dash),
        Text(
          extent={{-140,140},{140,110}},
          textColor={28,108,200},
          textString="%name")}),                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
This is a series connection of <code>N</code> <a href=\"modelica://FosterCauer.Components.Thermal.SingleCauer\">single Cauer elements</a>.
Initialization can be done by the parameter <code>T0[N]</code> (capacitor temperatures).
</p>
</html>"));
end Cauer;
