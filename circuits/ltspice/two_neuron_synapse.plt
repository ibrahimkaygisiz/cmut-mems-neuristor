[Transient Analysis]
{
   Npanes: 4
   {
      traces: 1 {34603011,0,"I(B_Neuron1_FN)"}
      X: ('m',1,0,0.0005,0.006)
      Y[0]: ('u',1,-5e-007,2e-006,1e-005)
      Y[1]: ('_',0,1e+308,0,-1e+308)
      Amps: ('u',0,0,0,-5e-007,2e-006,1e-005)
      Log: 0 0 0
      GridStyle: 1
   }
   {
      traces: 1 {524292,0,"V(v_synapse_bridge)"}
      X: ('m',1,0,0.0005,0.006)
      Y[0]: (' ',1,0,5,40)
      Y[1]: ('_',0,1e+308,0,-1e+308)
      Volts: (' ',0,0,1,0,5,40)
      Log: 0 0 0
      GridStyle: 1
   }
   {
      traces: 2 {524293,0,"V(neuron1_elastic_state)"} {524291,0,"V(neuron2_elastic_state)"}
      X: ('m',1,0,0.0005,0.006)
      Y[0]: (' ',1,-0.1,0.25,1.25)
      Y[1]: ('_',0,1e+308,0,-1e+308)
      Volts: (' ',0,0,1,-0.1,0.25,1.25)
      Log: 0 0 0
      GridStyle: 1
   }
   {
      traces: 1 {524294,0,"V(v_neuron2_spike_out)"}
      X: ('m',1,0,0.0005,0.006)
      Y[0]: (' ',1,-0.5,1,6)
      Y[1]: ('_',0,1e+308,0,-1e+308)
      Volts: (' ',0,0,1,-0.5,1,6)
      Log: 0 0 0
      GridStyle: 1
   }
}
