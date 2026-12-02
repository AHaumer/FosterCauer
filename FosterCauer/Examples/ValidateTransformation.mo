within FosterCauer.Examples;
model ValidateTransformation "Test transformation´functions"
  extends Modelica.Icons.Example;
  import FosterCauer.Functions.fosterToCauer;
  import FosterCauer.Functions.cauerToFoster;
  parameter Integer N(final min=1)=3 "Number of Foster/Cauer elements";
  parameter Real Rf[N]={0.4,0.2,0.1} "Foster resistances";
  parameter Real Tau[N]={0.1,1.0,10.} "Time constants";
  parameter Real Cf[N]=Tau./Rf "Foster capacitances";
  parameter Real Rc[N](each fixed=false) "Cauer-Resistances";
  parameter Real Cc[N](each fixed=false) "Cauer-Capacitances";
  parameter Real Rb[N](each fixed=false) "Back-calculated Foster-Resistances";
  parameter Real Cb[N](each fixed=false) "Back-calculated Foster-Capacitances";
  parameter Real Rd[N]=Rf - Rb "Differences of resistances";
  parameter Real Cd[N]=Cf - Cb "Differences of capacitances";
  parameter Real success=sum(abs(Rd)) + sum(abs(Cd));
initial equation
  (Rc, Cc) = fosterToCauer(Rf, Cf);
  (Rb, Cb) = cauerToFoster(Rc, Cc);
  annotation (experiment(
      StopTime = 1,
      Interval=0.1,
      Tolerance=1e-06));
end ValidateTransformation;
