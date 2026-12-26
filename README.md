![SonoMeasure: Clinical Ultrasound Measurement Suite cover](cover.png)

<div align="center">

# SonoMeasure: Clinical Ultrasound Measurement Suite

**A MATLAB application for clinical-style ultrasound measurements and reporting: fetal biometry and basic echocardiography.**

![Ultrasound](https://img.shields.io/badge/Domain-Clinical_Ultrasound-0f766e?style=for-the-badge)
![MATLAB version](https://img.shields.io/badge/MATLAB-R2020b%2B-orange?style=for-the-badge)
[![MATLAB](https://img.shields.io/badge/MATLAB-e16737?style=for-the-badge)](https://github.com/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite)
[![Stars](https://img.shields.io/github/stars/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite?style=for-the-badge)](https://github.com/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite/stargazers)
[![Forks](https://img.shields.io/github/forks/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite?style=for-the-badge)](https://github.com/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite/forks)
[![Last commit](https://img.shields.io/github/last-commit/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite?style=for-the-badge)](https://github.com/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite/commits)
![Status](https://img.shields.io/badge/Status-Educational_%2F_Research-blue?style=for-the-badge)

[Repository](https://github.com/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite)

</div>

---

## Overview

SonoMeasure is a modern MATLAB application for clinical-style ultrasound measurements and reporting. It supports **fetal biometry** and **basic echocardiographic** measurements through a clean, dark dashboard-style interface, with interactive calipers on real sample images and one-click report export.

## Features

### Fetal biometry

- BPD, HC, AC, and FL input.
- Estimated fetal weight using the **Hadlock 4-parameter** formula.
- HC/AC ratio and gestational age estimate from BPD.
- Automatic interpretation notes.

### Cardiac measurements

- LVIDd / LVIDs / IVS / LVPW input.
- Fractional shortening (FS).
- Ejection fraction by the **Teichholz** formula.
- End-diastolic volume and stroke volume.
- Relative wall thickness related notes.

### Tools

- Interactive caliper: 2-click distance measurement on the image.
- Real ultrasound sample images included (cardiac and fetal), with synthetic phantoms as fallback.
- One-click clinical-style report export.
- Modern dark dashboard GUI.

## Tech stack

| Layer | Technology |
|---|---|
| Language | MATLAB R2020b or newer (R2022a+ recommended) |
| Required toolbox | Image Processing Toolbox |
| Entry points | `START_HERE.m`, `SonoMeasureApp.m` |

## How to run

The app code lives in the nested `SonoMeasure/SonoMeasure_Final` folder:

```bash
git clone https://github.com/zanydruid6/SonoMeasure-Clinical-Ultrasound-Measurement-Suite.git
```

Then in MATLAB:

```matlab
cd('SonoMeasure-Clinical-Ultrasound-Measurement-Suite/SonoMeasure/SonoMeasure_Final')
START_HERE
```

Load a sample image, place calipers or enter measurements, review the calculated values and interpretation notes, then export the report.

---

## Author

**Hafizur Rahman Chowdhury** ([@zanydruid6](https://github.com/zanydruid6))

Medical Physics and Biomedical Instrumentation, Tampere University.

## Disclaimer

This project is for **educational and research use only**. It is not a medical device, is not clinically validated, and must not be used for clinical diagnosis, treatment planning, or patient-care decisions without independent verification by qualified professionals using commissioned, validated systems.
