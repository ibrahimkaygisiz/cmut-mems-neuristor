<Qucs Schematic 1.0.0>
<Properties>
  <View=0,-120,1220,800,1,0,0>
  <Grid=10,10,1>
  <DataSet=CMUT_QucsS_Testbench.dat>
  <DataDisplay=CMUT_QucsS_Testbench.dpl>
  <OpenDisplay=1>
  <Script=CMUT_QucsS_Testbench.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=METU ULTRAMEMS CMUT Neuristor Qucs-S / Ngspice OSDI Testbench>
  <FrameText1=Drawn By: Ibrahim Hakki Kaygisiz>
  <FrameText2=Date: 2026>
  <FrameText3=Revision: 2.0>
</Properties>
<Symbol>
</Symbol>
<Components>
  <Vdc V_Bias 1 160 200 18 -26 0 1 "31.5" 1>
  <GND * 1 160 250 0 0 0 0>
  <IProbe Pr_FN 1 230 140 -26 16 0 0>
  <cmut_neuristor_model N1 1 340 140 70 0 0 0 "22.0e-6" 1 "0.85e-6" 1 "180.0e-9" 1 "70.0e-9" 0 "3.9" 0 "0.542" 0 "33.0" 1 "29.0" 1 "40.0" 0 "7.45e-7" 0 "115.0" 0 "250.0e-12" 0 "25.0e6" 0 "1.5e-9" 0 "10.0e3" 0>
  <R R_Readout 1 440 200 15 -26 0 1 "1k" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <GND * 1 440 250 0 0 0 0>
  <R R_Monitor 1 340 230 15 -26 0 1 "10Meg" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "european" 0>
  <GND * 1 340 280 0 0 0 0>
  <.TR TR1 1 560 140 0 75 0 0 "lin" 1 "0" 1 "6 ms" 1 "600" 0 "Trapezoidal" 0 "2" 0 "5 us" 0 "1e-16" 0 "150" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "26.85" 0 "1e-3" 0 "1e-6" 0 "1" 0 "CroutLU" 0 "no" 0 "yes" 0 "0" 0>
</Components>
<Wires>
  <160 140 160 170 "" 0 0 0 "">
  <160 140 200 140 "V_drive" 180 110 15 "">
  <260 140 300 140 "" 0 0 0 "">
  <380 140 440 140 "V_sense_out" 410 110 15 "">
  <440 140 440 170 "" 0 0 0 "">
  <440 230 440 250 "" 0 0 0 "">
  <160 230 160 250 "" 0 0 0 "">
  <340 180 340 200 "X_membrane_norm" 365 190 10 "">
  <340 260 340 280 "" 0 0 0 "">
</Wires>
<Diagrams>
</Diagrams>
<Paintings>
</Paintings>
