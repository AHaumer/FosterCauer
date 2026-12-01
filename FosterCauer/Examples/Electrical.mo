within FosterCauer.Examples;
model Electrical
  extends Modelica.Icons.Example;
  import FosterCauer.Functions.fosterToCauer;
  parameter SI.Current I=100 "Stimulating current";
  parameter SI.Voltage V=20 "Ambient voltage";
  parameter SI.Voltage dV=100 "Voltage drop";
  parameter SI.Resistance R=dV/I "Total resistance";
  parameter Integer N(final min=2)=2 "Number of Foster/Cauer elements";
  parameter SI.Resistance Rf[N]={0.8, 0.2}*R "Foster-Resistances [Ohm or K/W]";
  parameter SI.Time Tau[N]={0.1, 10.} "Time constants";
  parameter SI.Capacitance Cf[N]=Tau./Rf "Foster-Capacitances [F or J/K]";
  parameter SI.Resistance Rc[N](each fixed=false)
    "Cauer-Resistances [Ohm or K/W]";
  parameter SI.Capacitance Cc[N](each fixed=false)
    "Cauer-Capacitances [F or J/K]";
  Components.Electrical.Foster foster(
    N=N,
    Rf=Rf,
    Cf=Cf) annotation (Placement(transformation(extent={{-10,20},{10,40}})));
  Components.Electrical.Cauer cauer(
    N=N,
    Rc=Rc,
    Cc=Cc,
    vC0=fill(V, N))
    annotation (Placement(transformation(extent={{-10,-40},{10,-20}})));
  Modelica.Electrical.Analog.Sources.ConstantCurrent constantCurrentF(I=I)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-30,30})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltageF(V=V)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,30})));
  Modelica.Electrical.Analog.Basic.Ground groundF
    annotation (Placement(transformation(extent={{10,0},{30,20}})));
  Modelica.Electrical.Analog.Sources.ConstantCurrent constantCurrentC(I=I)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-30,-30})));
  Modelica.Electrical.Analog.Sources.ConstantVoltage constantVoltageC(V=V)
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=270,
        origin={30,-30})));
  Modelica.Electrical.Analog.Basic.Ground groundC
    annotation (Placement(transformation(extent={{10,-60},{30,-40}})));
  Modelica.Electrical.Analog.Sensors.PotentialSensor potentialSensorF
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-20,50})));
  Modelica.Electrical.Analog.Sensors.PotentialSensor potentialSensorC
    annotation (Placement(transformation(
        extent={{-10,-10},{10,10}},
        rotation=90,
        origin={-20,-10})));
initial equation
  (Rc, Cc)=fosterToCauer(Rf, Cf);
equation
  connect(constantCurrentF.n, foster.p1)
    annotation (Line(points={{-30,40},{-10,40}}, color={0,0,255}));
  connect(constantCurrentF.p, foster.n1)
    annotation (Line(points={{-30,20},{-10,20}}, color={0,0,255}));
  connect(foster.n2, constantVoltageF.n)
    annotation (Line(points={{10,20},{30,20}}, color={0,0,255}));
  connect(foster.p2, constantVoltageF.p)
    annotation (Line(points={{10,40},{30,40}}, color={0,0,255}));
  connect(foster.n2, groundF.p)
    annotation (Line(points={{10,20},{20,20}}, color={0,0,255}));
  connect(constantCurrentC.p, cauer.n1)
    annotation (Line(points={{-30,-40},{-10,-40}}, color={0,0,255}));
  connect(constantCurrentC.n, cauer.p1)
    annotation (Line(points={{-30,-20},{-10,-20}}, color={0,0,255}));
  connect(cauer.p2, constantVoltageC.p)
    annotation (Line(points={{10,-20},{30,-20}}, color={0,0,255}));
  connect(cauer.n2, constantVoltageC.n)
    annotation (Line(points={{10,-40},{30,-40}}, color={0,0,255}));
  connect(cauer.n2, groundC.p)
    annotation (Line(points={{10,-40},{20,-40}}, color={0,0,255}));
  connect(constantCurrentF.n, potentialSensorF.p)
    annotation (Line(points={{-30,40},{-20,40}}, color={0,0,255}));
  connect(constantCurrentC.n, potentialSensorC.p)
    annotation (Line(points={{-30,-20},{-20,-20}}, color={0,0,255}));
  annotation (experiment(StopTime=60, Interval=0.01, Tolerance=1e-06),
      Documentation(info="<html>
<p>
This experiment compares a Foster and an equivalent Cauer model in the electrical domain.<br>
Compare <code>potentialSensorF.phi</code> (Foster) and <code>potentialSensorC.phi</code> (Cauer).
</p>
<h4>Note:</h4>
<p>
The sum of the resistances is defined by the voltage drop divided by the current <code>R = dV / I</code>.<br>
Chsnging the degree of the networks (i.e. the numner of elements <code>N</code>, 
you have to adapt the allocation of the total resistance <code>R</code> to the single Foster resistances <code>Rf[N]</code>, 
as well as the array of time constants <code>Tau[N]</code>.<br>
The Foster capacitances are calculated from the time constants and the Foster resistances: <code>Cf[N] = Tau ./ Rf</code>.<br>
The Cauer parameters are calculated using the function <a href=\"modelica://FosterCauer.Functions.fosterToCauer\">fosterToCauer</a>.
</p>
</html>"));
end Electrical;
