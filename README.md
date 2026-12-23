# Modeling and Control of a Propeller-Driven Pendulum

*Nonlinear modeling, linearization and feedback analysis in MATLAB and Simulink*

A control systems course project by **Ermia Abbasi**. A rod pivoted at its center is turned by a propeller at one end. The input is the motor speed ω and the output is the rod angle θ.

> **Note:** the project report and the handwritten derivations are in **Persian (فارسی)**. See [`docs/`](docs).

## Model

```
I·θ'' + b·θ' + m_p·g·L·sin θ = k_f·L·ω²        I = m·L²/3
```

| Parameter | Symbol | Value |
|-----------|--------|------:|
| Rod mass | m | 0.06 kg |
| Propeller and motor mass | m_p | 0.017 kg |
| Pivot to propeller distance | L | 0.25 m |
| Thrust coefficient | k_f | 0.004 |
| Damping coefficient | b | 0.001 |

Linearized transfer functions from Δω to Δθ:

| Operating point | Transfer function |
|-----------------|-------------------|
| θ = 90° | 10.331 / (s² + 0.8s) |
| θ = 45° | 8.687 / (s² + 0.8s + 23.586) |

## Results

### Linearization at 90°

![Nonlinear and linear Simulink models](images/model_90deg.png)

The gravity term drops out of the linear model because cos 90° = 0. The two models agree only for a short time. For a negative input step, the nonlinear system settles while the linear one diverges (yellow: nonlinear, blue: linear).

![Response to a negative step at 90 degrees](images/response_90deg_negative.png)

### Linearization at 45°

![Simulink models at 45 degrees](images/model_45deg.png)

For a step of 0.1, the linear model follows the nonlinear one closely.

![Response to a 0.1 step at 45 degrees](images/response_45deg.png)

| Metric | Linear | Nonlinear |
|--------|-------:|----------:|
| Final value (rad) | 0.8222 | 0.8235 |
| Peak time (s) | 0.65 | 0.66 |
| Overshoot | 76.9% | 76.6% |
| Damped frequency (rad/s) | 4.83 | 4.72 |

### Feedback around 90°

The linear model is closed with a gain K in the feedback path. It is stable for K > 0.

![Closed-loop Simulink model](images/model_feedback.png)

With K = 2 and a unit step, the output change settles at 1/K = 0.5 rad, leaving a steady-state error of 0.5. The loop stays stable for a ramp input, but the tracking error grows without bound.

![Closed-loop step response](images/response_feedback.png)

### Sensitivity to k_f

With the equilibrium input held fixed, a ±20% change in k_f alters the transient but not the final value.

![Effect of k_f variation](images/kf_sensitivity.png)

## Repository structure

```
models/
  untitled1.slx             nonlinear and linear models at 90°
  untitled2.slx             nonlinear and linear models at 45°
  untitled3.slx             closed-loop analysis
scripts/
  untitled.m                plant parameters and k_f variation study
docs/
  report_fa.pdf             simulation report (Persian)
  handwritten_theory_fa.pdf derivations (Persian)
images/                     figures used in this README
```

## How to run

Requirements: MATLAB and Simulink R2025b (the release the models were saved in) and the Control System Toolbox.

1. Run `scripts/untitled.m`. It loads the parameters and plots the k_f sensitivity study.
2. The script's loop leaves `k_f` at 0.0048, so enter `k_f = 4e-3` in the Command Window before simulating.
3. Open a model from `models/` and run the simulation.

To repeat the different cases, change the step block values (or the feedback gain) in the model.

## Acknowledgements

Google Gemini was used for the code.
