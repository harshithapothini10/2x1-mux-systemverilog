\# 2x1 Multiplexer Design and Verification



\## Project Description



This project implements and verifies a 2x1 multiplexer using

SystemVerilog. The design was simulated using EDA Playground,

and the waveform was analyzed using EPWave.



\## DUT Functionality



The 2x1 multiplexer contains:



\- Two data inputs: a and b

\- One select input: sel

\- One output: y



The functionality is:



| sel | Output |

|-----|--------|

| 0   | y = a  |

| 1   | y = b  |



The DUT is implemented using an always\_comb block with an

if-else statement.



\## Verification Approach



A self-checking SystemVerilog testbench is used to verify the DUT.



The testbench automatically generates all possible combinations

of a, b, and sel using a for loop.



For each test case, the expected output is calculated and compared

with the actual DUT output.



The testbench reports PASS when the actual and expected outputs

match and FAIL when they do not match.



\## Test Scenarios



All 8 possible combinations of the three input signals are tested:



| sel | a | b |

|-----|---|---|

| 0 | 0 | 0 |

| 0 | 0 | 1 |

| 0 | 1 | 0 |

| 0 | 1 | 1 |

| 1 | 0 | 0 |

| 1 | 0 | 1 |

| 1 | 1 | 0 |

| 1 | 1 | 1 |



\## Simulation Result



All test cases passed successfully.



The DUT output matched the expected output for all input

combinations.



Result:



8 Tests Passed

0 Tests Failed



\## Waveform



The waveform was generated using VCD dumping and viewed using

EPWave in EDA Playground.



\## Tools Used



\- SystemVerilog

\- EDA Playground

\- EPWave

\- Git

\- GitHub

