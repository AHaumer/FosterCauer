within FosterCauer.Components.Blocks;
block TemperatureDependency
  extends Modelica.Blocks.Interfaces.SISO(u(unit="W"), y(unit="W"));
  parameter SI.Temperature T_ref=293.15
    "Reference temperature";
  parameter SI.LinearTemperatureCoefficient alpha=0
    "Linear temperature coefficient";
  parameter SI.QuadraticTemperatureCoefficient beta=0
    "Quadratic temperature coefficient";
  Modelica.Blocks.Interfaces.RealInput T(unit="K", displayUnit="degC")
    "Connector of Real input signal" annotation (
      Placement(transformation(
        extent={{-20,-20},{20,20}},
        origin={0,-120},
        rotation=90)));
equation
  y = u*(1 + alpha*(T - T_ref) + beta*(T - T_ref)^2);
  annotation (Icon(graphics={
        Polygon(
          points={{-20,90},{-28,68},{-12,68},{-20,90}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-20,-88},{-20,68}}, color={192,192,192}),
        Polygon(
          points={{90,-80},{68,-72},{68,-88},{90,-80}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-90,-80},{68,-80}}, color={192,192,192}),
        Line(
          points={{-82,-80},{-80,-68},{-78,-60},{-76.8,-57.3},{-73.6,-47.9},{-67.9,
              -36.1},{-59.1,-22.2},{-46.2,-6.49},{-28.5,10.7},{-4.42,30},{27.7,51.3},
              {69.5,74.7},{80,80}},
          smooth=Smooth.Bezier,
          rotation=180)}));
end TemperatureDependency;
