within FosterCauer.Components.Electrical;
model SingleFoster "Single Foster element"
  extends Modelica.Electrical.Analog.Interfaces.FourPin;
  parameter SI.Resistance Rf "Foster resistance";
  parameter SI.Capacitance Cf "Foster capacitance";
  output SI.Voltage vC(start=0, fixed=true)=capacitor.v "Capacitor voltage";
  output SI.Power pLoss=resistor.LossPower "Loss power";
  Modelica.Electrical.Analog.Basic.Resistor resistor(R=Rf)
    annotation (Placement(transformation(extent={{-10,70},{10,90}})));
  Modelica.Electrical.Analog.Basic.Capacitor capacitor(C=Cf)
    annotation (Placement(transformation(extent={{-10,30},{10,50}})));
equation
  connect(n1, n2)
    annotation (Line(points={{-100,-100},{100,-100}}, color={0,0,255}));
  connect(resistor.p, capacitor.p) annotation (Line(points={{-10,80},{-20,80},{-20,
          40},{-10,40}}, color={0,0,255}));
  connect(resistor.n, capacitor.n) annotation (Line(points={{10,80},{20,80},{20,
          40},{10,40}}, color={0,0,255}));
  connect(p2, capacitor.n) annotation (Line(points={{100,100},{100,60},{20,60},{
          20,40},{10,40}}, color={0,0,255}));
  connect(p1, capacitor.p) annotation (Line(points={{-100,100},{-100,60},{-20,60},
          {-20,40},{-10,40}}, color={0,0,255}));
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
                                          color={28,108,200}),
        Line(points={{100,90},{100,30},{40,30}},
                                        color={28,108,200}),
        Line(points={{-90,-100},{90,-100}}, color={28,108,200})}),
                                                               Documentation(
        info="<html>
<p>
This is a single Foster element with a series resistor in parallel to a capacitor.<p>
Initialization can be done by the alias variable <code>vC</code> (capacitor voltage).
</p>
</html>"));
end SingleFoster;
