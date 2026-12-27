Task 02: Write Verilog
Project Overview
This project focuses on designing and implementing a simple digital controller using Verilog HDL as part of the SWYNEX Technologies VLSI Design Internship.

The objective is to develop synthesizable digital logic, create a testbench, and validate the design using the supplied practice dataset.
Objective
Implement a digital logic module based on the given input conditions and verify its output through simulation.
Logic Specification
The output is HIGH only when:
- Reset = 0
- Enable = 1
- Input A = 1
- Input B = 1
Boolean Expression:
assign output_y = (~reset) & enable & input_a & input_b;


Inputs and Output
Signal	Description
reset	Active-high reset
enable	Enable control
input_a	First logic input
input_b	Second logic input
output_y	Generated output
Project Structure
SWYNEX-Write-Verilog/
│
├── digital_controller.v
├── tb_digital_controller.v
├── practice-data(1).csv
├── data-dictionary(1).csv
├── validation-template(1).csv
└── README.md


Tools Used
- Verilog HDL
- Icarus Verilog (simulation)
- Visual Studio Code
- GitHub
Implementation
The digital controller is implemented using a continuous assignment statement and basic Boolean logic operators.

digital_controller.v
module digital_controller(
    input reset,
    input enable,
    input input_a,
    input input_b,
    output output_y
);

assign output_y = (~reset) & enable & input_a & input_b;

endmodule


Testbench
tb_digital_controller.v
`timescale 1ns/1ps

module tb_digital_controller;

reg reset, enable, input_a, input_b;
wire output_y;

digital_controller uut(
    reset, enable, input_a, input_b, output_y
);

initial begin

    $monitor("R=%b E=%b A=%b B=%b Y=%b",
              reset, enable, input_a, input_b, output_y);

    reset=0; enable=1; input_a=1; input_b=1;
    #10;

    reset=0; enable=1; input_a=1'bx; input_b=1;
    #10;

    reset=1; enable=1; input_a=1; input_b=1;
    #10;

    $finish;
end

endmodule


Verification and Validation
Three test scenarios are included in the testbench, following the supplied validation template:
1. Normal input condition.
2. Missing input condition.
3. Constraint violation condition. learning-guide (1).pdf
Expected Simulation Output:
R=0 E=1 A=1 B=1 Y=1
R=0 E=1 A=x B=1 Y=x
R=1 E=1 A=1 B=1 Y=0


Test Case	Expected Output
Normal input	1
Missing input (X)	X
Reset active	0
The uploaded practice dataset contains 16 input combinations. The testbench above demonstrates three selected scenarios.

Actual simulation results are pending.
Simulation Commands
iverilog -o sim_out digital_controller.v tb_digital_controller.v
vvp sim_out


Learning Outcomes
- Understanding Verilog HDL fundamentals.
- Implementing Boolean expressions.
- Designing synthesizable combinational logic.
- Writing Verilog testbenches.
- Performing simulation-based verification.
- Managing project files using GitHub.
Conclusion
This project provided practical experience in Verilog coding, digital logic implementation, testbench development, and functional verification as part of the VLSI Design Internship.
