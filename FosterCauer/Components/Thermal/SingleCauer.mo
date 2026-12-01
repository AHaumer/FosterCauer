within FosterCauer.Components.Thermal;
model SingleCauer "Single Cauer element"
  extends FosterCauer.BaseComponents.BaseElement1D;
  parameter SI.ThermalResistance Rc;
  parameter SI.HeatCapacity Cc;
  output SI.Temperature T(start=293.15, fixed=true)=heatCapacitor.T
    "Temperature of hat capacitor";
  Modelica.Thermal.HeatTransfer.Components.HeatCapacitor heatCapacitor(C=Cc)
    annotation (Placement(transformation(extent={{-30,-20},{-10,-40}})));
  Modelica.Thermal.HeatTransfer.Components.ThermalResistor thermalResistor(R=Rc)
    annotation (Placement(transformation(extent={{0,-10},{20,10}})));
equation
  connect(port_a, thermalResistor.port_a)
    annotation (Line(points={{-100,0},{0,0}},  color={191,0,0}));
  connect(thermalResistor.port_b, port_b)
    annotation (Line(points={{20,0},{100,0}}, color={191,0,0}));
  connect(heatCapacitor.port, thermalResistor.port_a)
    annotation (Line(points={{-20,-20},{-20,0},{0,0}}, color={191,0,0}));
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
        Line(points={{-40,0},{-100,0}}, color={238,46,47}),
        Line(points={{60,0},{100,0}}, color={238,46,47}),
        Text(
          extent={{-140,140},{140,110}},
          textColor={28,108,200},
          textString="%name")}),                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
This is a single Cauer element with a series resistor and a heat capacitor at the input.<p>
Initialization can be done by the alias variable <code>T</code> (capacitor temperature).
</p>
</html>"));
end SingleCauer;
