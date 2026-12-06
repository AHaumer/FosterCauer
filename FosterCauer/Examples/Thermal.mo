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
  parameter SI.Time Tf[N]={0.1, 10.}
    "Time constants";
  parameter SI.HeatCapacity Cf[N]=Tf./Rf
    "Foster-Capacitances [F or J/K]";
  parameter SI.ThermalResistance Rc[N](each fixed=false)
    "Cauer-Resistances [Ohm or K/W]";
  parameter SI.HeatCapacity Cc[N](each fixed=false)
    "Cauer-Capacitances [F or J/K]";
  Components.Thermal.PrescribedHeatFlow prescribedHeatFlowC
    annotation (Placement(transformation(extent={{-50,-70},{-30,-50}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature
                                                         prescribedTemperatureC
    annotation (Placement(transformation(extent={{50,-70},{30,-50}})));
  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor temperatureSensorC
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=270,
        origin={-20,-40})));
  Components.Thermal.Cauer cauer(
    N=N,
    Rc=Rc,
    Cc=Cc,
    T0=fill(T, N))
    annotation (Placement(transformation(extent={{-10,-70},{10,-50}})));
  Components.Thermal.PrescribedHeatFlow prescribedHeatFlowF
    annotation (Placement(transformation(extent={{-50,-10},{-30,10}})));
  Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature prescribedTemperatureF
    annotation (Placement(transformation(extent={{50,-10},{30,10}})));
  Modelica.Thermal.HeatTransfer.Celsius.TemperatureSensor temperatureSensorF
    annotation (Placement(transformation(
        extent={{10,-10},{-10,10}},
        rotation=270,
        origin={-20,20})));
  Components.Thermal.Foster foster(
    N=N,
    Rf=Rf,
    Cf=Cf)
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Components.Blocks.Foster fosterBlock(
    N=N,
    Rf=Rf,
    Cf=Cf,
    useConstantAmbient=false)
    annotation (Placement(transformation(extent={{-10,50},{10,70}})));
  Modelica.Blocks.Sources.Constant ambient(k=T)
    annotation (Placement(transformation(extent={{90,-10},{70,10}})));
  Modelica.Blocks.Sources.Step lossPower(height=P)
    annotation (Placement(transformation(extent={{-90,-10},{-70,10}})));
  Components.Blocks.TemperatureDependency temperatureDependency
    annotation (Placement(transformation(extent={{-50,70},{-30,50}})));
initial equation
  (Rc, Cc)=fosterToCauer(Rf, Cf);
equation
  connect(prescribedHeatFlowC.port, cauer.port_a)
    annotation (Line(points={{-30,-60},{-10,-60}},
                                               color={191,0,0}));
  connect(cauer.port_b,prescribedTemperatureC .port)
    annotation (Line(points={{10,-60},{30,-60}},
                                             color={191,0,0}));
  connect(temperatureSensorC.port, cauer.port_a)
    annotation (Line(points={{-20,-50},{-20,-60},{-10,-60}}, color={191,0,0}));
  connect(prescribedHeatFlowF.port, foster.port_a)
    annotation (Line(points={{-30,0},{-10,0}}, color={191,0,0}));
  connect(foster.port_b, prescribedTemperatureF.port)
    annotation (Line(points={{10,0},{30,0}}, color={191,0,0}));
  connect(temperatureSensorF.port, foster.port_a)
    annotation (Line(points={{-20,10},{-20,0},{-10,0}},   color={191,0,0}));
  connect(ambient.y, prescribedTemperatureF.T)
    annotation (Line(points={{69,0},{52,0}}, color={0,0,127}));
  connect(ambient.y,prescribedTemperatureC .T)
    annotation (Line(points={{69,0},{60,0},{60,-60},{52,-60}},
                                             color={0,0,127}));
  connect(lossPower.y,prescribedHeatFlowC .Q_flow)
    annotation (Line(points={{-69,0},{-60,0},{-60,-60},{-50,-60}},
                                               color={0,0,127}));
  connect(lossPower.y, prescribedHeatFlowF.Q_flow)
    annotation (Line(points={{-69,0},{-50,0}}, color={0,0,127}));
  connect(ambient.y, fosterBlock.ambient) annotation (Line(points={{69,0},{60,0},
          {60,40},{0,40},{0,48}}, color={0,0,127}));
  connect(lossPower.y, temperatureDependency.u) annotation (Line(points={{-69,0},
          {-60,0},{-60,60},{-52,60}}, color={0,0,127}));
  connect(temperatureDependency.y, fosterBlock.u)
    annotation (Line(points={{-29,60},{-12,60}}, color={0,0,127}));
  connect(fosterBlock.y, temperatureDependency.T) annotation (Line(points={{11,
          60},{20,60},{20,80},{-40,80},{-40,72}}, color={0,0,127}));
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
<h4>WARNING</h4>
<p>
For comparison, there is a <strong>FICTIONAL</strong> Foster model. 
Note that a thermal capacitor dependent on derivative of temperature difference is not existent in reality!
</p>
</html>"));
end Thermal;
