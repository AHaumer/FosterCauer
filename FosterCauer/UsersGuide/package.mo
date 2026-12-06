within FosterCauer;
package UsersGuide "User's Guide"
  extends Modelica.Icons.Information;

  annotation (
    preferredView="info",
    DocumentationClass=true,
    Documentation(info="<html>
<h4>Foster models</h4>
<p>
consist of a series connection of resistors in parallel to capacitors. 
They provide a mathematical equivalent for the temperature trajectory defined by a sum of exponential functions. 
The parameters can be obtained by curve fitting and identifying the single time constants. 
The internal nodes do not correspond to any physical measurements.
</p>
<h4>Cauer models</h4>
<p>
provide a series connection of resistors with capacitors connected to common ground.
Using correct parameterization, the internal nodes correspond to physical measurements. 
As an example from power electronics the path of heat tranport junction - case - heatsink - ambient is used.
</p>
<table border=\"0\" cellspacing=\"0\" cellpadding=\"2\">
  <caption><strong>Fig. 1:</strong> Foster and Cauer models in the electrical and in the thermal domain</caption>
  <tr>
    <td>
      <img src=\"modelica://FosterCauer/Resources/Images/FosterCauer.png\">
    </td>
  </tr>
</table>
<h4>Note</h4>
<p>
Thermal capacitors store energy due to the change of absolute temperature of a mass. 
There is no thermal component that stores energy due to the change of temperature difference between two points.
Therefore, only Cauer models can be implemented in the thermal domain.<br>
For comparison, there is a <strong>FICTIONAL</strong> <a href=\"modelica://FosterCauer.Components.Thermal.Foster\">Foster model</a>, 
based on a <strong>FICTIONAL</strong> <a href=\"modelica://FosterCauer.Components.Thermal.ThermalCapacitor\">thermal capacitor</a>
Note that a thermal capacitor dependent on derivative of temperature difference is not existent in reality!<br>
The sum of the resistors is the same in both equivalent representations, but the single resistors are different.<br>
The ohmic losses in equivalent Foster and Cauer circuits are equal, but the energy stored in the capacitors is different.
</p>
<h4>Caution</h4>
<p>
Since in the Cauer ciruit a capacitor is located at the input, it is not possible to connect an ideal voltage source there. 
Instead, a voltage source with inner resistance or a current source has to be used.
</p>
<h4>Transformation between Foster and Cauer parameters</h4>
<p>
In many programming languages like Python and Matlab, routines are available for transformation between Cauer and Foster parameters.
In this library the Modelica functions <a href=\"modelica://FosterCauer.Functions.fosterToCauer\">fosterToCauer</a> 
and <a href=\"modelica://FosterCauer.Functions.cauerToFoster\">cauerToFoster</a> have been implemented with help of Google Gemini.
</p>
<h4>Additional information</h4>
<p>
<strong>Ronald M. Foster</strong> (1896-1998) was an American engineer working on filter for telephone line. 
1924 he published \"A Reactance Theorem\" and decribed how a how the frequency response of circuits 
can be represented mathematically using RC elements connected in series.
</p>
<p>
<strong>Wilhelm Cauer</strong> (1900-1945) was a German mathematician.
Inspired by Foster's work, he developed the continued fraction equivalent circuits. 
He is considered the founder of network synthesis.
</p>
</html>"));
end UsersGuide;
