# 2D Rocket Trajectory Simulator (MATLAB)

A physics-based 2D trajectory simulator built in MATLAB that compares ideal vacuum projectile motion against a realistic flight path accounting for quadratic atmospheric drag.

## Physics & Numerical Method
* **Ideal Trajectory:** Computed using closed-form kinematic equations.
* **Atmospheric Drag Trajectory:** Solved via **Euler numerical integration** (`dt = 0.05s`) incorporating quadratic aerodynamic drag:
  $$F_d = \frac{1}{2} \rho v^2 C_d A$$
* **Parameters Used:** Launch velocity $v_0 = 250\text{ m/s}$, launch angle $\theta = 45^\circ$, mass $m = 15\text{ kg}$, drag coefficient $C_d = 0.35$, cross-sectional area $A = 0.05\text{ m}^2$, and sea-level air density $\rho = 1.225\text{ kg/m}^3$.

## Sample Telemetry Output (`45° Launch`)
| Metric | Ideal (Vacuum) | Realistic (With Drag) |
| :--- | :--- | :--- |
| **Max Altitude** | 1,592.76 m | 668.45 m |
| **Downrange Distance** | 6,363.96 m | 1,716.76 m |
| **Range Lost to Drag** | — | **73.02%** |

## Trajectory Comparison Plot
![Trajectory Comparison](trajectory_comparison.png)

## How to Run
1. Clone this repository or download `rocket_trajectory.m`.
2. Open the script in MATLAB and click **Run**.
3. View the telemetry summary in the Command Window; the plot saves automatically as `trajectory_comparison.png`.
