within FosterCauer.Components.Electrical;
model Cauer "Series connected single Cauer elements"
  extends Modelica.Electrical.Analog.Interfaces.FourPin;
  parameter Integer N(final min=2)=2 "Degree of network";
  parameter SI.Resistance Rc[N] "Cauer resistances";
  parameter SI.Capacitance Cc[N] "Cauer capacitances";
  output SI.Voltage vC[N]=singleCauer.vC "Capacitor voltages";
  parameter SI.Voltage vC0[N] "Initial capacitor voltages"
    annotation(Dialog(group="Initialization"));
  parameter Boolean fixed[N]=fill(true, N)
    annotation(Dialog(group="Initialization"));
  SingleCauer singleCauer[N](Rc=Rc, Cc=Cc, vC(start=vC0, fixed=fixed))
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
equation
  for k in 1:N-1 loop
    connect(singleCauer[k].p2,singleCauer[k + 1].p1);
    connect(singleCauer[k].n2,singleCauer[k + 1].n1);
  end for;
  connect(p1, singleCauer[1].p1)
    annotation (Line(points={{-100,100},{-100,10},{-10,10}}, color={0,0,255}));
  connect(n1, singleCauer[1].n1) annotation (Line(points={{-100,-100},{-100,-10},
          {-10,-10}},color={0,0,255}));
  connect(singleCauer[N].p2, p2)
    annotation (Line(points={{10,10},{100,10},{100,100}}, color={0,0,255}));
  connect(singleCauer[N].n2, n2)
    annotation (Line(points={{10,-10},{100,-10},{100,-100}},
                                                           color={0,0,255}));
  annotation (Icon(graphics={
        Rectangle(
          extent={{0,60},{60,40}},
          lineColor={28,108,200},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(points={{-76,10},{-24,10}}, color={28,108,200}),
        Line(points={{-76,-10},{-24,-10}}, color={28,108,200}),
        Line(points={{-50,10},{-50,50},{0,50}},  color={28,108,200}),
        Line(points={{-50,-10},{-50,-100}}, color={28,108,200}),
        Line(points={{60,50},{100,50},{100,90}},
                                        color={28,108,200},
          pattern=LinePattern.Dash),
        Text(
          extent={{-140,150},{140,120}},
          textColor={28,108,200},
          textString="%name"),
        Line(points={{-50,50},{-100,50},{-100,90}},
                                          color={28,108,200},
          pattern=LinePattern.Dash),
        Text(
          extent={{6,-100},{166,-130}},
          textColor={28,108,200},
          textString="N=%N"),
        Line(points={{-4,-160},{176,-160}}, color={28,108,200}),
        Text(
          extent={{-40,-40},{100,-70}},
          textColor={28,108,200},
          textString="N=%N"),
        Line(points={{-90,-100},{90,-100}}, color={28,108,200})}),
                                       Documentation(info="<html>
<p>
This is a series connection of <code>N</code> <a href=\"modelica://FosterCauer.Components.Electrical.SingleCauer\">single Cauer elements</a>.
Initialization can be done by the parameter <code>vC0[N]</code> (capacitor voltages).
</p>
</html>"));
end Cauer;
