# SWYNEX-Simulate-testbench
# Task 03 – Simulate Testbench

## 1. Project Overview

This project focuses on simulating and validating a digital controller using Verilog/SystemVerilog.

The objective is to execute testbench cases, compare expected outputs with observed outputs, and document the simulation results.

The project uses the fictional practice dataset supplied as part of the SWYNEX VLSI Design Internship.

## 2. Objective

- Simulate the digital controller using a testbench.
- Apply the supplied practice input data.
- Compare expected and observed outputs.
- Identify PASS and FAIL conditions.
- Document assumptions, decisions, and limitations.

## 3. Project Structure

```text
SWYNEX-Simulate-testbench/
│
├── README.md
│
├── src/
│   └── design.sv
│
├── testbench/
│   └── testbench.sv
│
├── data/
│   └── practice-data.csv
│
├── validation/
│   └── validation.csv
│
└── evidence/
    ├── T3_Testbench.png
    └── T3_Simulation.png
```

## 4. Controller Logic

The digital controller follows the Boolean expression:

**Y = NOT(reset) AND enable AND input_a AND input_b**

The output becomes HIGH (1) only when reset is LOW (0), enable is HIGH (1), and both input signals are HIGH (1).

For all other input combinations, the output remains LOW (0).

## 5. Testbench Implementation

A SystemVerilog testbench was developed to verify the digital controller.

The testbench:

- Applies all 16 test cases from the supplied practice dataset.
- Introduces a 10 ns simulation delay between test cases.
- Compares the observed output with the expected output.
- Displays PASS or FAIL for each test case.
- Calculates the total number of passed and failed cases.

## 6. Simulation Setup

| Parameter | Details |
|---|---|
| Hardware Description Language | SystemVerilog |
| Simulator | Icarus Verilog |
| Simulation Environment | EDA Playground |
| Input Dataset | practice-data.csv |
| Number of Test Cases | 16 |
| Simulation Delay | 10 ns per test case |

## 7. Validation

The validation process compares the expected output from the supplied dataset with the observed simulation output.

Three important test conditions include:

| Test ID | Test Condition | Expected Output |
|---|---|---|
| T01 | All inputs LOW | 0 |
| T08 | All required conditions satisfied | 1 |
| T16 | Reset asserted | 0 |

Detailed validation results are available in `validation/validation.csv`.

## 8. Assumptions and Decisions

- The supplied practice dataset contains fictional test inputs.
- All input signals are considered binary (0 or 1).
- The controller follows the Boolean expression established in the previous task.
- All 16 supplied test cases are included in the simulation.
- A 10 ns delay is used between consecutive test cases.
- No real client data or production systems are used.

## 9. Limitations

- The project is simulation-based and does not involve physical FPGA hardware.
- Only the 16 supplied binary test cases are evaluated.
- Physical timing characteristics and hardware behaviour are not evaluated.
- The simulation does not represent a real-world client implementation.

## 10. Evidence

Simulation screenshots and validation evidence are available in the `evidence/` directory.

The screenshots demonstrate the testbench implementation and simulation output.

## 11. Conclusion

The project demonstrates the simulation and validation of a digital controller using SystemVerilog.

The testbench automates input application and output comparison, providing a structured approach to verifying the controller's logical behaviour.
