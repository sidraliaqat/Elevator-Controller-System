# Elevator Controller System

A 4-floor Elevator Controller System implemented using **Verilog HDL** and **Finite State Machine (FSM)** design.

## Introduction
This project implements a 4-floor elevator controller capable of handling multiple floor requests, deciding movement direction, and controlling door operations. The elevator uses a one-hot encoding scheme for floor requests and FSM for control logic.

## Features
- FSM-based elevator controller
- Handles multiple floor requests
- Automatic direction decision
- Door timing control

## System Specifications
**Inputs**
- `clk` : System clock (1 bit)  
- `reset` : System initialization (1 bit)  
- `req` : Floor requests (4 bits, one-hot encoded)

**Outputs**
- `floor` : Current elevator floor (2 bits)  
- `direction` : 1 = moving, 0 = idle  
- `door` : 1 = open, 0 = closed

## How to Run
1. Open ModelSim.  
2. Compile `src/elevator_controller.v` and `src/elevator_tb.v`.  
3. Run the simulation.

## Project Files
- `elevator_controller.v` → Verilog module for elevator  
- `elevator_tb.v` → Testbench  
- `report.pdf` → Detailed project report  

