within FosterCauer.Components.Electrical;
model Foster "Series connected single Foster elements"
  extends Modelica.Electrical.Analog.Interfaces.FourPin;
  parameter Integer N(final min=2)=2 "Degree of network";
  parameter SI.Resistance Rf[N] "Foster resistances";
  parameter SI.Capacitance Cf[N] "Foster capacitances";
  output SI.Voltage vC[N]=singleFoster.vC "Capacitor voltages";
  parameter SI.Voltage vC0[N]=zeros(N) "Initial capacitor voltages"
    annotation(Dialog(group="Initialization"));
  parameter Boolean fixed[N]=fill(true, N)
    annotation(Dialog(group="Initialization"));
  output SI.Power pLoss=sum(singleFoster.pLoss) "Total loss power";
  SingleFoster singleFoster[N](Rf=Rf, Cf=Cf, vC(start=vC0, fixed=fixed))
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
equation
  for k in 1:N-1 loop
    connect(singleFoster[k].p2,singleFoster[k + 1].p1);
    connect(singleFoster[k].n2,singleFoster[k + 1].n1);
  end for;
  connect(p1, singleFoster[1].p1)
    annotation (Line(points={{-100,100},{-100,10},{-10,10}}, color={0,0,255}));
  connect(n1, singleFoster[1].n1)
    annotation (Line(points={{-100,-100},{-100,-10},
          {-10,-10}}, color={0,0,255}));
  connect(singleFoster[N].p2, p2)
    annotation (Line(points={{10,10},{100,10},{100,100}}, color={0,0,255}));
  connect(singleFoster[N].n2, n2)
    annotation (Line(points={{10,-10},{100,-10},{100,-100}}, color={0,0,255}));
  annotation (Icon(graphics={
        Text(
          extent={{-140,150},{140,120}},
          textColor={28,108,200},
          textString="%name"),
        Rectangle(
          extent={{-30,70},{30,50}},
          lineColor={28,108,200},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-26,0},{26,0}},
          color={28,108,200},
          origin={10,0},
          rotation=90),
        Line(
          points={{-26,0},{26,0}},
          color={28,108,200},
          origin={-10,0},
          rotation=90),
        Line(points={{-30,60},{-40,60},{-40,0},{-10,0}}, color={28,108,200}),
        Line(points={{30,60},{40,60},{40,0},{10,0}}, color={28,108,200}),
        Line(points={{-40,30},{-100,30},{-100,90}},
                                          color={28,108,200},
          pattern=LinePattern.Dash),
        Line(points={{100,90},{100,30},{40,30}},
                                        color={28,108,200},
          pattern=LinePattern.Dash),
        Text(
          extent={{-80,-40},{80,-70}},
          textColor={28,108,200},
          textString="N=%N"),
        Line(points={{-90,-100},{90,-100}}, color={28,108,200})}),
                                       Documentation(info="<html>
<p>
This is a series connection of <code>N</code> <a href=\"modelica://FosterCauer.Components.Electrical.SingleFoster\">single Foster elements</a>.
Initialization can be done by the parameter <code>vC0[N]</code> (capacitor voltages).
</p>
</html>"));
end Foster;
