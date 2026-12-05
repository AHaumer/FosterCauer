within FosterCauer.Components.Electrical;
model SingleCauer "Single Cauer element"
  extends Modelica.Electrical.Analog.Interfaces.FourPin;
  parameter SI.Resistance Rc "Cauer resistance";
  parameter SI.Capacitance Cc "Cauer capacitance";
  output SI.Voltage vC(start=0, fixed=true)=capacitor.v "Capacitor voltage";
  output SI.Power pLoss=resistor.LossPower "Loss power";
  Modelica.Electrical.Analog.Basic.Resistor resistor(R=Rc)
    annotation (Placement(transformation(extent={{0,20},{20,40}})));
  Modelica.Electrical.Analog.Basic.Capacitor capacitor(C=Cc)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-20,0})));
equation
  connect(resistor.n, p2)
    annotation (Line(points={{20,30},{100,30},{100,100}}, color={0,0,255}));
  connect(resistor.p, capacitor.p)
    annotation (Line(points={{0,30},{-20,30},{-20,10}},
                                                color={0,0,255}));
  connect(capacitor.p, p1)
    annotation (Line(points={{-20,10},{-20,30},{-100,30},{-100,100}},
                                                             color={0,0,255}));
  connect(n1, n2)
    annotation (Line(points={{-100,-100},{100,-100}}, color={0,0,255}));
  connect(capacitor.n, n2) annotation (Line(points={{-20,-10},{-20,-100},
          {100,-100}}, color={0,0,255}));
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
                                        color={28,108,200}),
        Text(
          extent={{-140,150},{140,120}},
          textColor={28,108,200},
          textString="%name"),
        Line(points={{-50,50},{-100,50},{-100,90}},
                                          color={28,108,200}),
        Line(points={{-90,-100},{90,-100}}, color={28,108,200})}),
                                                                 Documentation(
        info="<html>
<p>
This is a single Cauer element with a series resistor and a capacitor at the input connected to the common.<p>
Initialization can be done by the alias variable <code>vC</code> (capacitor voltage).
</p>
</html>"));
end SingleCauer;
