within FosterCauer.Examples;
model InvestigateThermal
  extends Modelica.Icons.Example;
  import FosterCauer.Functions.fosterToCauer;
  parameter SI.Power Pnom=Pref*
    (1 + alpha*(Tnom - Tref) + beta*(Tnom - Tref)^2)  "Nominal power at Tnom";
  parameter SI.Power Pref=100 "Nominal power at Tref";
  parameter SI.Temperature Tnom=393.15 "Nominal temperature";
  parameter SI.Temperature Tref=293.15 "Reference temperatur";
  parameter SI.LinearTemperatureCoefficient alpha=4e-3 "Lin.Temp.Coeff";
  parameter SI.QuadraticTemperatureCoefficient beta=0 "Quad.Temp.Coeff";
  parameter SI.Power Pact=100 "Actual power at Tref";
  parameter SI.Temperature Tamb=293.15 "Actual ambient temperature";
  parameter SI.ThermalResistance R=(Tnom - Tref)/Pnom "Total thermal resistance";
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
  output SI.Temperature T[N]=cauer.T
    "Temperatures of heat capacitors";
  Components.Thermal.FixedHeatFlow fixedHeatFlow(
    Q_flow=Pact,
    T_ref=Tref,
    alpha=alpha,
    beta=beta)
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
  Modelica.Thermal.HeatTransfer.Sources.FixedTemperature fixedTemperature(T=Tamb)
    annotation (Placement(transformation(extent={{50,-10},{30,10}})));
  Components.Thermal.Cauer cauer(
    N=N,
    Rc=Rc,
    Cc=Cc,
    T0=fill(Tamb, N))
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor temperatureSensor annotation(
    Placement(transformation(origin={-20,20},     extent={{10,-10},{-10,10}},      rotation = 270)));
initial equation
  (Rc, Cc)=fosterToCauer(Rf, Cf);
equation
  connect(fixedHeatFlow.port, cauer.port_a)
    annotation (Line(points={{-30,0},{-10,0}}, color={191,0,0}));
  connect(cauer.port_b, fixedTemperature.port)
    annotation (Line(points={{10,0},{30,0}}, color={191,0,0}));
  connect(fixedHeatFlow.port, temperatureSensor.port) annotation(
    Line(points={{-30,0},{-20,0},{-20,10}},
                                        color = {191, 0, 0}));
  annotation (experiment(StartTime = 0, StopTime = 60, Interval = 0.01, Tolerance = 1e-06),
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
This example is derived from the <a href=\"modelica://FosterCauer.Examples.Thermal\">thermal</a> example 
to investigate the influences of:
</p>
<ul>
<li>the number of Foster/Cauer elements <code>N</code></li>
<li>the allocation of the total resistance to the single Foster resistances <code>Rf[N]</code></li>
<li>the time constants <code>Tau[N]</code></li>
<li>the temperature dependency of the loss power <code>alpha</code> and <code>beta</code></li>
<li>the actual loss power <code>Pact</code></li>
</ul>
<p>
The temperature dependency of the loss power is modeled like a resistance with quadratic temperature dependency: 
<code>(1 + &alpha;&sdot;(T - T<sub>ref</sub>) + &beta;&sdot;(T - T<sub>ref</sub>)<sup>2</sup>)<code> 
</p>
</html>"));
end InvestigateThermal;
