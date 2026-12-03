within FosterCauer.Examples;
model ValidateTransformation "Test transformation´functions"
  extends Modelica.Icons.Example;
  import FosterCauer.Functions.fosterToCauer;
  import FosterCauer.Functions.cauerToFoster;
  import FosterCauer.Types.Sorting;
  parameter Integer N(final min=1)=3 "Number of Foster/Cauer elements";
  parameter Real Rf[N]={0.4,0.2,0.1} "Foster resistances";
  parameter Real Tf[N]={0.1,1.0,10.} "Foster time constants";
  parameter Real Cf[N]=Tf./Rf "Foster capacitances";
  parameter Real Rc[N](each fixed=false) "Cauer-Resistances";
  parameter Real Cc[N](each fixed=false) "Cauer-Capacitances";
  parameter Real Rb[N](each fixed=false) "Back-calculated Foster-Resistances";
  parameter Real Cb[N](each fixed=false) "Back-calculated Foster-Capacitances";
  parameter Real Tb[N]=Rb.*Cb "Back-calculated Foster-time constants";
  parameter Real Rd[N]=Rf - Rb "Differences of resistances";
  parameter Real Cd[N]=Cf - Cb "Differences of capacitances";
  parameter Real Td[N]=Tf - Tb "Differences of time constants";
  parameter Real sumRd=sum(abs(Rd));
  parameter Real sumCd=sum(abs(Cd));
  parameter Real sumTd=sum(abs(Td));
initial equation
  (Rc, Cc) = fosterToCauer(Rf, Cf);
  (Rb, Cb) = cauerToFoster(Rc, Cc, sorting=Sorting.None);
  annotation (experiment(
      StopTime = 1,
      Interval=0.1,
      Tolerance=1e-06));
end ValidateTransformation;
