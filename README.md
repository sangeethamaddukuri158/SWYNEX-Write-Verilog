# SWYNEX Technologies – VLSI Design Internship

## Task 02: Write Verilog

Task 02: Write Verilog

Project Overview:

This project focuses on designing and implementing a simple digital controller using Verilog HDL as part of the SWYNEX Technologies VLSI Design Internship.

The objective is to develop synthesizable digital logic, create a testbench, and validate the design using the supplied practice dataset.

Objective:

Implement a digital logic module based on the given input conditions and verify its output through simulation.

Logic Specification:

The output is HIGH only when:

Reset = 0

Enable = 1

Input A = 1

Input B = 1

Boolean Expression:

assign output_y = (~reset) & enable & input_a & input_b;

Inputs and Output:

Signal Description

resetActive-high reset
enableEnable control
input_aFirst logic input
input_bSecond logic input
output_yGenerated output

Project Structure:

SWYNEX-Write-Verilog/
│
├── digital_controller.v
├── tb_digital_controller.v
├── practice-data(1).csv
├── data-dictionary(1).csv
├── validation-template(1).csv
└── README.md

Tools Used:

.Verilog HDL

.Icarus Verilog (simulation)

.Visual Studio Code

.GitHub

Implementation:

The digital controller is implemented using a continuous assignment statement and basic Boolean logic operators.

Verification and Validation:

Three test scenarios are included in the testbench, following the supplied validation template:

1.Normal input condition.

2.Missing input condition.

3.Constraint violation condition. 

Simulation Commands:

iverilog -o sim_out digital_controller.v tb_digital_controller.v
vvp sim_out

Learning Outcomes:

.Understanding Verilog HDL fundamentals.

.Implementing Boolean expressions.

.Designing synthesizable combinational logic.

.Writing Verilog testbenches.

.Performing simulation-based verification.

.Managing project files using GitHub.

Conclusion:

This project provided practical experience in Verilog coding, digital logic implementation, testbench development, and functional verification as part of the VLSI Design Internship.


