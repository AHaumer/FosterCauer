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
based on a <strong>FICTIONAL</strong> <a href=\"modelica://FosterCauer.Components.ThermalCapacitor\">thermal capacitor</a>
Note that a thermal capacitor dependent on derivative of temperature difference is not existent in reality!<br>
The sum of the resistors is the same in both equivalent representations, but the single resistors are different.
</p>
<h4>Transformation Foster to Cauer parameters</h4>
<p>
In many programming languages like Python and Matlab, routines are available for calculating Cauer parameters from Foster parameters.
In this library the Modelica function <a href=\"modelica://FosterCauer.Functions.fosterToCauer\">fosterToCauer</a> has been implemented with help of Google Gemini.
</p>
</html>"));
end UsersGuide;
