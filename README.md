# Vehicle Traction Control — PID vs. Nonlinear MPC

Simulink/Simscape traction control system for a single driven (rear) wheel,
comparing two control strategies under a road surface that switches
repeatedly between **dry**, **wet**, and **icy** conditions:

1. **PID** — closed-loop slip regulation
2. **Nonlinear MPC** — slip regulation using real-time road-friction
   coefficients as a measured disturbance

The target operating band is **slip = 0.10–0.15**, the region of peak
longitudinal tire friction for the dry-asphalt tire model used here.

## Requirements

- MATLAB + Simulink
- Simscape / Simscape Driveline (Tire (Magic Formula), Vehicle Body blocks)
- Model Predictive Control Toolbox (for the NMPC model)

## Running

1. Open the desired model.
2. For the NMPC model, first run `setupNLMPC.m` in the MATLAB
   Command Window — this builds the `nlobj` controller object that the
   Nonlinear MPC Controller block references. **This must be re-run any
   time MATLAB is restarted**, since `nlobj` lives only in the base
   workspace.
3. Run the simulation. Solver is fixed-step, `Ts = 0.05 s`, `ode23t`
   (implicit — required for the Simscape physical network).

## Key parameters

| Parameter | Value |
|---|---|
| Vehicle mass | 1200 kg |
| Wheel rolling radius | 0.3 m |
| Tire/wheel inertia | 1.5 kg·m² |
| Rear-wheel normal load (measured, steady state) | ≈ 2750 N |
| Target slip band | 0.10 – 0.15 |
| Road schedule | dry → wet → icy, every 30 s |

## Results

**Wheel slip is the primary metric** — it's what a traction control
system is actually regulating.

| PID | Nonlinear MPC |
|---|---|

- **PID:** keeps slip bounded (~0.03–0.23) but never converges — it only
  reacts to slip error, so it re-chases the correct torque after every
  road transition, producing a continuous sawtooth.
- **NMPC:** holds slip close to the 0.10–0.15 target for most of each
  cycle, with only a brief, self-recovering spike at each transition
  (largest at dry→icy). Feeding the real-time road coefficients in as a
  measured disturbance lets the controller's internal model adapt
  immediately instead of waiting for error to build up.

### Quantitative comparison

Metric: **average deviation of slip from the 0.15 target** over the full
300 s road-switching run (time-average of |slip − 0.15|; lower is better).


| Controller | Avg. deviation from 0.15 | Relative to PID |
|---|---|---|
| PID | 0.0429 | baseline |
| Nonlinear MPC | 0.0093 | 4.6× lower (78% reduction) |

## Author

Abutu Favour

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

Running the models requires MATLAB and Simulink, which are licensed separately by MathWorks.
