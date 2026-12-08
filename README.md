# CMUT MEMS Neuristor Compact Model and SPICE Circuits

Behavioral VerilogA compact model and LTspice transient circuits reproducing and extending the memristor free CMUT MEMS neuristor architecture [1], [2]. Instead of switching unpredictable metal filaments inside solid oxide films, this device pairs the mechanical pull in hysteresis of a suspended circular silicon membrane with Fowler Nordheim quantum electron tunneling across doped polysilicon dimples.

![Two Neuron LTspice Synapse Cascade](figures/fig2_ltspice_two_neuron_synapse.png)

## Physical Operating Principle

A capacitive micromachined ultrasonic transducer operates as a threshold spiking neuron when driven near mechanical instability. At the baseline METU ULTRAMEMS geometry with a `22.0 um` membrane radius, `850 nm` polysilicon thickness, `180 nm` vacuum gap, and `70 nm` silicon dioxide insulation, raising bias voltage deflects the plate downward until electrostatic attraction exceeds spring stiffness at `33 V` collapse. Lowering bias afterward keeps the membrane latched until spring restoring force releases it at `29 V`, creating a deterministic `4 V` bistable window with negligible DC leakage across the physical vacuum gap.

Above `40 V` oxide contact onset and `77 V` resistive collapse, electrons tunnel across compressed polysilicon dimples along an exponential Fowler Nordheim characteristic with an average contact resistance near `4.5 kOhm` [1]. Pre collapse electrostatic attraction lowers net spring stiffness, shifting mechanical resonance from `140 kHz` down to `90 kHz` in capacitive operation and from `260 kHz` down to `190 kHz` in resistive operation, while dielectric trapped charge shifts future collapse thresholds dynamically.

## Repository Structure

```text
cmut-mems-neuristor/
├── README.md
├── LICENSE
├── CITATION.cff
├── .gitignore
├── models/
│   └── verilog-a/
│       ├── cmut_neuristor_model.va
│       ├── test_ngspice_osdi.cir
│       └── qucs-s_project/
│           ├── CMUT_QucsS_Testbench.sch
│           ├── cmut_neuristor_model.sym
│           ├── cmut_neuristor_model.va
│           ├── cmut_neuristor_model_props.json
│           └── cmut_neuristor_model_symbol.json
├── circuits/
│   └── ltspice/
│       ├── single_cell_charge_trap.asc
│       ├── single_cell_charge_trap.plt
│       ├── two_neuron_synapse.asc
│       └── two_neuron_synapse.plt
├── data/
│   ├── ltspice_single_cell_waveforms.csv
│   ├── ltspice_two_neuron_waveforms.csv
│   └── ngspice_osdi_verified_output.txt
├── figures/
│   ├── fig1_ltspice_single_cell_charge_trap.png
│   ├── fig2_ltspice_two_neuron_synapse.png
│   └── fig3_ngspice_veriloga_osdi.png
└── docs/
    ├── MEMS_Neuristor_Review_and_Modeling_Paper.pdf
    └── CMUT_Neuristor_Simulation_Manual.pdf
```

## Circuit Validation Against Reference Specs

Both SPICE schematics and the OpenVAF VerilogA OSDI module were run directly against reference behavior reported by Vize and Bayram [1].

| Operating Characteristic | Experimental Reference | LTspice Single Cell | LTspice Two Neuron | Ngspice OSDI VerilogA |
| :--- | :--- | :--- | :--- | :--- |
| Capacitive collapse threshold | `33 V` nominal | `33.0 V` nominal base | `33.0 V` post Neuron 2 | `33.0 V` nominal base |
| Elastic snapback release | `29 V` nominal | `29.0 V` baseline | `29.0 V` reset at `4.367 ms` | `29.0 V` smooth release |
| Dielectric charge trapping shift | Threshold drops after write | `3.987 V` trap peak | Shared `150 pF` integration | Enabled via internal `n_trap` |
| Tunneling readout output | Sharp action spike | `1.038 mA` and `1.038 V` peak | `12.70 uA` to `5.26 uA` taper | `0.1180 V` across `100 Ohm` |
| Transient solver points | Continuous waveforms | `1294` points in `0.368 s` | `1343` points in `0.452 s` | `645` rows after `0.65 s` build |

In `circuits/ltspice/single_cell_charge_trap.asc`, the `78.0 V` write pulse generates a `1.038 mA` Fowler Nordheim burst and charges `C_trap` up to `3.987 V`, decaying gradually toward `1.889 V` over `R_retention`. Because trapped charge subtracts from the required gate drive, sub threshold probe pulses at `31.2 V` and `30.2 V` trigger full collapse with normalized deflection reaching `1.000`, whereas a late `29.5 V` pulse stays uncollapsed at `0.001` once trapped voltage decays to `2.112 V`.

![Single Cell LTspice Charge Trap Transient](figures/fig1_ltspice_single_cell_charge_trap.png)

In `circuits/ltspice/two_neuron_synapse.asc`, both neurons include independent mechanical inertia and elastic spring recovery networks. As the shared `150 pF` synaptic bridge node charges from `0 V` up to `36.10 V`, net voltage across Neuron 1 narrows so sequential presynaptic bursts taper physically from `12.70 uA`, `8.37 uA`, `6.35 uA`, down to `5.26 uA`. Post synaptic Neuron 2 collapses at `2.854 ms` to emit a `4.910 V` output pulse across `1 kOhm`, then elastically resets at `4.367 ms` once `R_Syn_Leak` discharges the bridge toward `23.00 V`.

Compiling `models/verilog-a/cmut_neuristor_model.va` with OpenVAF completed in `0.65 s` and produced `645` transient data rows in Ngspice 46, matching the `78.0 V` write pulse and subsequent `31.2 V` and `30.2 V` lowered threshold collapses with `C_infinity` smooth hyperbolic tangent expressions.

![Ngspice OSDI VerilogA Transient Verification](figures/fig3_ngspice_veriloga_osdi.png)

## Hardware Scope and Realistic Limitations

Suspended silicon membranes switch at `10 kHz` to `260 kHz`, which places CMUT neuristors roughly four to five orders of magnitude slower than gigahertz digital GPUs. This architecture is not intended for cloud large language model training or dense tensor acceleration. Instead, it targets always on acoustic wake word detection, biomedical ultrasonic threshold sensing, and autonomous edge event counting where open vacuum isolation eliminates idle leakage until an analog signal exceeds mechanical pull in. Multi cell chip integration still faces high collapse bias requirements spanning `33 V` to `77 V` compared to `1 V` CMOS logic alongside fabrication mismatch across etched cavities.

## Running the Simulations

Open `circuits/ltspice/single_cell_charge_trap.asc` or `circuits/ltspice/two_neuron_synapse.asc` in LTspice and run transient simulation directly; paired `.plt` files stack all measured nodes automatically. Pre computed waveform CSV exports reside inside `data/`.

To compile the VerilogA compact model into an OSDI binary and simulate in Ngspice 46, or launch the QucsS schematic inside `models/verilog-a/qucs-s_project/`:

```powershell
cd models\verilog-a
openvaf cmut_neuristor_model.va -o cmut_neuristor_model.osdi
ngspice_con -b test_ngspice_osdi.cir
```

Further background theory, fabrication comparisons, and node level setup steps are provided in [the review paper](docs/MEMS_Neuristor_Review_and_Modeling_Paper.pdf) and [the simulation manual](docs/CMUT_Neuristor_Simulation_Manual.pdf).

## References

[1] B. Vize and B. Bayram, "A memristor free MEMS neuristor utilizing CMUT voltage hysteresis and Fowler Nordheim tunneling," *Journal of Micromechanics and Microengineering*, vol. 35, no. 12, art. no. 125002, Dec. 2025, doi: https://doi.org/10.1088/1361-6439/ae248b

[2] ULTRAMEMS Research Laboratory, "MEMS Neuristor Project, Patent PCT/TR2024/051394, and Interactive Tunneling Simulations," Middle East Technical University, 2026. Available: https://ultramems-eee.metu.edu.tr/index.html

## License

Released under the MIT License; see [LICENSE](LICENSE).
