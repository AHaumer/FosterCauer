within FosterCauer.Examples;
model Thermal
  extends Modelica.Icons.Example;
  import FosterCauer.Functions.fosterToCauer;
  parameter SI.Power P=100 "Stimulating heat flow";
  parameter SI.Temperature T=293.15 "Ambient temperature";
  parameter SI.TemperatureDifference dT=100 "Temperature rise";
  parameter SI.ThermalResistance R=dT/P "Total thermal resistance";
  parameter Integer N(final min=2)=2 "Number of Foster/Cauer elements";
  parameter SI.ThermalResistance Rf[N]={0.8, 0.2}*R
    "Foster-Resistances [Ohm or K/W]";
  parameter SI.Time Tau[N]={0.1, 10.}
    "Time constants";
  parameter SI.HeatCapacity Cf[N]=Tau./Rf
    "Foster-Capacitances [F or J/K]";
  parameter SI.ThermalResistance Rc[N](each fixed=false)
    "Cauer-Resistances [Ohm or K/W]";
  parameter SI.HeatCapacity Cc[N](each fixed=false)
    "Cauer-Capacitances [F or J/K]";
  Modelica.Thermal.HeatTransfer.Sources.FixedHeatFlow fixedHeatFlow(Q_flow=P)
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
  Modelica.Thermal.HeatTransfer.Sources.FixedTemperature fixedTemperature(T=T)
    annotation (Placement(transformation(extent={{50,-10},{30,10}})));
  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor temperatureSensor
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={-20,-20})));
  Components.Thermal.Cauer cauer(
    N=N,
    Rc=Rc,
    Cc=Cc,
    T0=fill(T, N))
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
initial equation
  (Rc, Cc)=fosterToCauer(Rf, Cf);
equation
  connect(fixedHeatFlow.port, cauer.port_a)
    annotation (Line(points={{-30,0},{-10,0}}, color={191,0,0}));
  connect(cauer.port_b, fixedTemperature.port)
    annotation (Line(points={{10,0},{30,0}}, color={191,0,0}));
  connect(temperatureSensor.port, cauer.port_a)
    annotation (Line(points={{-20,-10},{-20,0},{-10,0}}, color={191,0,0}));
  annotation (experiment(StartTime = 0, StopTime = 60, Interval = 0.01, Tolerance = 1e-06),
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
This experiment demonstrates a Cauer model in the thermal domain.<br>
Compare <code>temperatureSensor.T</code> with the results obtained with 
the <a href=\"modelica://FosterCauer.Examples.Electrical\">electrical</a> example.
</p>
<h4>Note:</h4>
<p>
The sum of the thermal resistances is defined by the temperature rise divided by the heat flow <code>R = dT / P</code>.<br>
Chsnging the degree of the networks (i.e. the numner of elements <code>N</code>, 
you have to adapt the allocation of the total resistance <code>R</code> to the single Foster resistances <code>Rf[N]</code>, 
as well as the array of time constants <code>Tau[N]</code>.<br>
The Foster capacitances are calculated from the time constants and the Foster resistances: <code>Cf[N] = Tau ./ Rf</code>.<br>
The Cauer parameters are calculated using the function <a href=\"modelica://FosterCauer.Functions.fosterToCauer\">fosterToCauer</a>.
</p>
</html>"));
end Thermal;
