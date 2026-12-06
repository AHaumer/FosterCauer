within FosterCauer.Components.Thermal;
model ThermalCapacitor "FICTIONAL thermal capacitor"
  extends Modelica.Thermal.HeatTransfer.Interfaces.Element1D(dT(start=0));
  parameter SI.HeatCapacity C "FICTIONAL thermal capacitance";
equation
  C*der(dT) = Q_flow;
  annotation (Icon(graphics={
        Rectangle(
          extent={{-10,28},{10,-28}},
          pattern=LinePattern.None,
          fillColor={192,192,192},
          fillPattern=FillPattern.Forward),
        Line(points={{-90,0},{-10,0}},color={238,46,47}),
        Line(points={{-10,28},{-10,-28}},
                                        color={238,46,47}),
        Line(points={{10,28},{10,-28}},
                                      color={238,46,47}),
        Line(points={{10,0},{90,0}},color={238,46,47}),
        Text(
          extent={{-150,90},{150,50}},
          textString="%name",
          textColor={0,0,255})}), Documentation(info="<html>
<h4>WARNING</h4>
<p>
This is a <strong>FICTIONAL</strong> thermal capacitor equivalent to the electrical capacitor. 
Such a device does not exits in reality, this model is only used for modeling.
</p>
</html>"));
end ThermalCapacitor;
