within FosterCauer.BaseComponents;
partial model BaseElement1D
  "Partial heat transfer element with two HeatPort connectors that does not store energy"
  SI.HeatFlowRate Q_flow "Heat flow rate from port_a -> port_b";
  SI.TemperatureDifference dT "port_a.T - port_b.T";
public
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port_b
    annotation (Placement(transformation(extent={{90,-10},{110,10}})));
equation
  dT = port_a.T - port_b.T;
  port_a.Q_flow = Q_flow;
  annotation (Documentation(info="<html>
<p>
This partial model contains the basic connectors and variables to
allow heat transfer models to be created that <strong>do not store energy</strong>,
This model defines and includes equations for the temperature
drop across the element, <strong>dT</strong>, and the heat flow rate
into the element at port_a, <strong>Q_flow</strong>.
</p>
<p>
By extending this model, it is possible to implement simple by drag-and-drop of heat transfer components.
</p>
</html>"));
end BaseElement1D;
