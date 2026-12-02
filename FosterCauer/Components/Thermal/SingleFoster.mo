within FosterCauer.Components.Thermal;
model SingleFoster "FICTIONAL Single Foster element"
  extends FosterCauer.BaseComponents.BaseElement1D(dT(start=0, fixed=true));
  parameter SI.ThermalResistance Rf "Foster resistance";
  parameter SI.HeatCapacity Cf "Foster capacitance";
  Modelica.Thermal.HeatTransfer.Components.ThermalResistor
                                            thermalResistor(
                                                     R=Rf)
    annotation (Placement(transformation(extent={{-10,10},{10,30}})));
  ThermalCapacitor                           thermalCapacitor(
                                                       C=Cf)
    annotation (Placement(transformation(extent={{-10,-30},{10,-10}})));
equation
  connect(thermalCapacitor.port_a, thermalResistor.port_a) annotation (Line(
        points={{-10,-20},{-20,-20},{-20,20},{-10,20}}, color={191,0,0}));
  connect(thermalResistor.port_b, thermalCapacitor.port_b) annotation (Line(
        points={{10,20},{20,20},{20,-20},{10,-20}}, color={191,0,0}));
  connect(port_b, thermalCapacitor.port_b) annotation (Line(points={{100,0},{20,
          0},{20,-20},{10,-20}}, color={191,0,0}));
  connect(port_a, thermalResistor.port_a) annotation (Line(points={{-100,0},{-20,
          0},{-20,20},{-10,20}}, color={191,0,0}));
  annotation (Icon(graphics={
        Text(
          extent={{-140,150},{140,120}},
          textColor={28,108,200},
          textString="%name"),
        Rectangle(
          extent={{-30,40},{30,20}},
          lineColor={238,46,47},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-26,0},{26,0}},
          color={238,46,47},
          origin={10,-30},
          rotation=90),
        Line(
          points={{-26,0},{26,0}},
          color={238,46,47},
          origin={-10,-30},
          rotation=90),
        Line(points={{-30,30},{-40,30},{-40,-30},{-10,-30}},
                                                         color={238,46,47}),
        Line(points={{30,30},{40,30},{40,-30},{10,-30}},
                                                     color={238,46,47}),
        Line(points={{-40,0},{-100,0}},   color={238,46,47}),
        Line(points={{100,0},{40,0}},   color={238,46,47})}),  Documentation(
        info="<html>
<p>
This is a single Foster element with a series thermal resistor in parallel to a thermal capacitor.<p>
Initialization can be done by the alias variable <code>dT</code> (temperature difference).
</p>
<h4>WARNING</h4>
<p>
This is a fictional element not existent in reality, only for modeling!
</p>
</html>"));
end SingleFoster;
