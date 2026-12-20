# SVIR Bacterial Meningitis Vaccination Model

MATLAB numerical simulations for my B.Tech. thesis in Industrial Mathematics at the **Federal University of Technology, Akure (FUTA)**, Nigeria: *Modelling the Vaccination of Bacterial Meningitis Transmission Dynamics* (`MTS599`, Supervisor: Dr. A. S. Afolabi, 2026).

## Model Overview

The system models bacterial meningitis transmission across four compartments using a nonlinear, autonomous system of ordinary differential equations (ODEs), incorporating imperfect vaccination and waning immunity:

* **$S(t)$** — Susceptible population
* **$V(t)$** — Vaccinated population
* **$I(t)$** — Infected population
* **$R(t)$** — Recovered population

with total population $N = S + V + I + R$.

### Governing Equations

$$\frac{dS}{dt} = \Lambda - \frac{\beta S I}{N} - \nu S + \omega V - \mu S$$

$$\frac{dV}{dt} = \nu S - \epsilon \frac{\beta V I}{N} - \omega V - \mu V$$

$$\frac{dI}{dt} = \frac{\beta S I}{N} + \epsilon \frac{\beta V I}{N} - (\gamma + \mu) I$$

$$\frac{dR}{dt} = \gamma I - \mu R$$

## Parameters & Baseline Values

| Symbol | Parameter | Baseline Value |
| :--- | :--- | :--- |
| $\Lambda$ | Recruitment rate | `50` |
| $\beta$ | Transmission rate | `0.45` |
| $\nu$ | Vaccination rate | `0.20` |
| $\gamma$ | Recovery rate | `0.15` |
| $\mu$ | Natural death rate | `0.00004` |
| $\omega$ | Waning immunity rate | `0.02` |
| $\epsilon$ | Vaccine failure rate | `0.10` |

**Initial Conditions:** $[S_0, V_0, I_0, R_{\text{init}}] = [900, 80, 20, 0]$  
**Simulation Horizon:** $t \in [0, 100]$ days (solved using `ode45`)

## Repository Structure

```text
meningitis-svir-model/
├── main.m          # Runs baseline simulation, parameter sweeps, and exports plots
├── SVIR_Model.m    # Autonomous SVIR ODE system function
├── Graphs/         # Generated high-resolution figures (600 DPI PNG)
└── README.md
