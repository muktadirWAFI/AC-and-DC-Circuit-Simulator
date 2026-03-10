# AC/DC Circuit Simulator in MATLAB

This repository contains a **MATLAB-based AC/DC circuit simulator** that analyzes electrical circuits from a text-based input file. The simulator computes important circuit parameters such as **voltage**, **current**, and **power**, and for AC circuits it also generates the **phasor diagram**.

The project is designed to take circuit information from a structured text file, process the circuit elements, solve the network, and display the required outputs.

## Project Overview

This simulator supports both:

- **DC circuit analysis**
- **AC circuit analysis**

For DC circuits, the program calculates electrical quantities in steady-state form.

For AC circuits, the program performs sinusoidal steady-state analysis using frequency information and computes quantities in phasor form, including the phasor representation of voltages and currents.

## Features

- Accepts circuit data from a **text input file**
- Supports both **AC** and **DC** analysis
- Computes:
  - Node voltages
  - Branch currents
  - Power
- Generates **phasor diagrams** for AC circuits
- Supports common circuit elements and sources
- Built in **MATLAB**

## Repository Contents

- `projectcode38_39.m` – main MATLAB project code for the AC/DC circuit simulator
- `Actestckt.txt` – sample input text file for testing the simulator
- `photo_2023-03-07_00-25-10.jpg` – sample circuit image
- `README.md` – project documentation

## Input Format

The simulator takes input through a **text file**.

### Rules of Input

1. The information must be provided through a **text file** as input.
2. The **first line** must specify the analysis type:
   - `AC`
   - `DC`

   If the analysis type is `AC`, the **frequency** must be written after a space on the same line.

   Example:
   ```text
   AC 50
The second line must contain the number of the following elements in this exact order:

Nodes

Resistors

Inductors

Capacitors

Independent voltage sources

Independent current sources

VDVS

VDCS

CDCS

CDVS

The next lines must be written in netlist format.

The order of the netlist entries must follow the same sequence mentioned in the second line.

For current-dependent sources, the serial number of the corresponding independent voltage source must be mentioned in the third argument.

Each circuit element must be written using its own identifier. For example:

R for resistor

L for inductor

C for capacitor

V for independent voltage source

G or other identifiers for dependent sources according to the project format

Each netlist line contains the element name followed by the required node numbers and value.

A sample input file is provided as Actestckt.txt.

Example:

AC 60
4 2 2 1 1 0 0 1 0 0
R1 1 2 0.5
R2 3 4 16
L1 2 3 0.003183
L2 4 0 0.03183
C1 3 0 0.0001326
V1 1 0 120 0
G1 0 3 3 4 2
Explanation of the Sample Input

AC 60
Indicates AC analysis with frequency 60 Hz.

4 2 2 1 1 0 0 1 0 0
Means:

4 Nodes

2 Resistors

2 Inductors

1 Capacitor

1 Independent voltage source

0 Independent current sources

0 VDVS

1 VDCS

0 CDCS

0 CDVS

R1 1 2 0.5
Resistor R1 is connected between nodes 1 and 2 with resistance 0.5 ohm.

R2 3 4 16
Resistor R2 is connected between nodes 3 and 4 with resistance 16 ohm.

L1 2 3 0.003183
Inductor L1 is connected between nodes 2 and 3 with inductance 0.003183 H.

L2 4 0 0.03183
Inductor L2 is connected between node 4 and ground with inductance 0.03183 H.

C1 3 0 0.0001326
Capacitor C1 is connected between node 3 and ground with capacitance 0.0001326 F.

V1 1 0 120 0
Independent voltage source V1 is connected between node 1 and ground with magnitude 120 and phase angle 0°.

G1 0 3 3 4 2
connected between 3 to 0, dependent on node voltage between 3 and 4 and the gain is 2

## Author

**Md Muktadir Hasan** 
