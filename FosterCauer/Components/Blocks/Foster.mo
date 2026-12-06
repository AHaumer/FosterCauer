within FosterCauer.Components.Blocks;
block Foster "Foster transfer function"
  extends Modelica.Blocks.Interfaces.SISO(u(unit="W"),     y(unit="K",
        displayUnit="degC"));
  parameter Integer N(final min=1)=2 "Degree of network";
  parameter SI.ThermalResistance Rf[N] "Foster resistances";
  parameter SI.HeatCapacity Cf[N] "Foster capacitances";
  parameter SI.Time Tf[N]=Rf.*Cf "Foster time constants";
  parameter Boolean useConstantAmbient=true "Otherwise input";
  parameter SI.Temperature T=293.15 "Ambient temperature"
    annotation(Dialog(enable=useConstantAmbient));
  output SI.TemperatureDifference sdT[N]=singleFoster.y
    "Single temperature differences";
  parameter SI.TemperatureDifference dT0[N]=zeros(N)
    "Initial temperature differences"
    annotation(Dialog(group="Initialization"));
  parameter Boolean fixed[N]=fill(true, N)
    annotation(Dialog(group="Initialization"));
  Modelica.Blocks.Interfaces.RealInput ambient(unit="K", displayUnit="degC")
    if not useConstantAmbient "Connector of Real input signal"
                                     annotation (Placement(transformation(
        extent={{-20,-20},{20,20}},
        origin={0,-120},
        rotation=90)));
  Modelica.Blocks.Math.MultiSum multiSum(nu=3)
    annotation (Placement(transformation(extent={{40,-10},{60,10}})));
  Modelica.Blocks.Continuous.FirstOrder singleFoster[N](k=Rf,
    T=Tf,
    initType={if fixed[k] then Modelica.Blocks.Types.Init.InitialOutput else
      Modelica.Blocks.Types.Init.NoInit for k in 1:N},
    y_start=dT0)
    annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));
  Modelica.Blocks.Routing.Replicator replicator(nout=N)
    annotation (Placement(transformation(extent={{-80,-10},{-60,10}})));
  Modelica.Blocks.Sources.Constant constantAmbient if useConstantAmbient
    annotation (Placement(transformation(extent={{-40,-90},{-20,-70}})));
protected
  Modelica.Blocks.Interfaces.RealInput ambient1
    "Connector of Real input signal" annotation (Placement(transformation(
        extent={{-4,-4},{4,4}},
        origin={0,-80},
        rotation=90), iconTransformation(
        extent={{-2,-2},{2,2}},
        rotation=90,
      origin={0,-80})));
equation
  connect(u, replicator.u)
    annotation (Line(points={{-120,0},{-82,0}}, color={0,0,127}));
  connect(replicator.y, singleFoster.u)
    annotation (Line(points={{-59,0},{-42,0}}, color={0,0,127}));
  connect(multiSum.y, y)
    annotation (Line(points={{61.7,0},{110,0}}, color={0,0,127}));
  connect(ambient, ambient1)
    annotation (Line(points={{0,-120},{0,-80}}, color={0,0,127}));
  connect(constantAmbient.y, ambient1)
    annotation (Line(points={{-19,-80},{0,-80}}, color={0,0,127}));
  connect(ambient1, multiSum.u[1]) annotation (Line(points={{0,-80},{0,-2.33333},
          {40,-2.33333}}, color={0,0,127}));
  connect(singleFoster.y, multiSum.u[2:3]) annotation (Line(points={{-19,0},{-10,
          0},{-10,2.33333},{40,2.33333}}, color={0,0,127}));
  annotation (Icon(graphics={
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
        Line(points={{100,0},{40,0}},   color={238,46,47})}));
end Foster;
