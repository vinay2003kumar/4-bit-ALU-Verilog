# 4-bit ALU Design using Verilog HDL

## Overview
Designed a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL as part of the HDL-based System Design Lab at IIT (ISM) Dhanbad.

## Introduction
An Arithmetic Logic Unit (ALU) is a fundamental building block of a digital processor responsible for performing arithmetic and logical operations on binary data. It plays an important role in digital systems by executing mathematical computations, logical evaluations, and comparison operations based on control signals.
This project focuses on the design and functional verification of a 4-bit Arithmetic Logic Unit (ALU) using Verilog Hardware Description Language (HDL). The ALU takes two 4-bit binary operands (A and B) along with a 3-bit selection input (ALU_Sel) to determine the operation to be performed.
The designed ALU supports various arithmetic and logical operations, including addition, subtraction, multiplication, bitwise AND, OR, and XOR. It also incorporates comparison functionality to determine whether operand A is greater than, less than, or equal to operand B. These comparison results are indicated through dedicated status flags.
The design follows a modular structural modelling approach, where individual arithmetic and logic units are developed as separate components and integrated to form the complete ALU. This approach improves design organization, modularity, and reusability.

The primary objective of this project is to understand RTL design concepts, structural modelling, component instantiation, and functional verification of digital circuits using Verilog HDL.

## Features
- 4-bit input operands (A and B).
- Arithmetic operations: Addition, Subtraction and Multiplication.
- Comparison operations: Greater Than, Less Than and Equal To.
- Logical operations: AND, OR and XOR.
- NOP operation.
- Comparison flag generation.

## Design Methodology
- Structural Modelling
- Component Instantiation
- Modular RTL Design

## Tools Used
- Xilinx Vivado

## Verification
- Functional verification through Verilog testbench simulation and waveform analysis.
  
## Repository Structure
- RTL: Verilog design modules.
- Testbench: Simulation testbench.
- Simulation: Simulation waveforms.
