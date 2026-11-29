# SonoMeasure — Clinical Ultrasound Measurement Suite

![MATLAB](https://img.shields.io/badge/MATLAB-R2020b+-orange.svg)
![License](https://img.shields.io/badge/License-MIT-blue.svg)
![Domain](https://img.shields.io/badge/Domain-Clinical_Ultrasound-teal.svg)
![Status](https://img.shields.io/badge/Status-Educational-green.svg)

**SonoMeasure** is a modern MATLAB application for clinical-style ultrasound measurements and reporting.  
It supports **fetal biometry** and **basic echocardiographic** measurements with a clean dashboard-style interface.

> **Disclaimer**  
> This is an educational and research prototype only.  
> It is **not** a medical device and must **not** be used for clinical diagnosis or treatment decisions.

---

## Features

### Fetal Biometry
- BPD, HC, AC, FL input
- Estimated Fetal Weight using **Hadlock 4-parameter** formula
- HC/AC ratio
- Gestational age estimate from BPD
- Automatic interpretation notes

### Cardiac Measurements
- LVIDd / LVIDs / IVS / LVPW
- Fractional Shortening (FS)
- Ejection Fraction (Teichholz formula)
- End-diastolic volume, stroke volume
- Relative wall thickness related notes

### Tools
- Interactive caliper (2-click distance measurement)
- Real ultrasound sample images included
- Synthetic phantoms as fallback
- One-click clinical report export
- Modern dark dashboard GUI

---

## Requirements

- MATLAB **R2020b** or newer (recommended R2022a+)
- **Image Processing Toolbox**

---

## Quick Start

1. Clone or download this repository
2. Open MATLAB
3. Navigate into the project folder
4. Run:

```matlab
START_HERE
