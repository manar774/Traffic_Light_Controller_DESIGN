# Traffic Light Controller

A Verilog RTL implementation of a four-way traffic light controller for a road intersection. The design uses a finite state machine (FSM) and a programmable timing mechanism to manage traffic flow between North-South and East-West directions.

The controller was simulated using ModelSim and implemented on an FPGA using Vivado. A clock-divider generates one-second timing intervals, allowing realistic traffic-light sequencing directly on hardware.

## Features

- Four-way intersection traffic control
- FSM-based architecture with four operational states
- Configurable traffic-light timing through clock division
- Automatic North-South and East-West phase switching
- Synchronous operation with asynchronous reset
- ModelSim verification environment
- FPGA implementation and bitstream generation using Vivado

## FSM States

- North-South Green
- North-South Yellow
- East-West Green
- East-West Yellow

The controller alternates between traffic directions while ensuring safe transition through dedicated yellow-light states.