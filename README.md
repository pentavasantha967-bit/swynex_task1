Task 01: Specify Logic (task1)
Swynex Technologies - VLSI Design Internship (Task 01).   What is insidesrc/task1.v: Synchronous sequential RTL module (task1).   tb/task1_tb.v: Verilog testbench (task1_tb) with $monitor and test cases t02, t01, and t03.   evidence/waveform_task1.png: Simulation waveform screenshot.   Truth Table (evaluated on posedge clk for 1-bit input_a and input_b)
reset | enable | input_a | input_b | expected_output
1   |   X    |    X    |    X    |       0
0   |   X    |    0    |    0    |       0
0   |   X    |    0    |    1    |       0
0   |   0    |    1    |    0    |       0
0   |   1    |    1    |    0    |       0
0   |   0    |    1    |    1    |       0
0   |   1    |    1    |    1    |       1
0   |   X    |    x    |    x    |       0  
#Clock and ResetClock:
Positive edge (posedge clk), starts at 1 and toggles every 1 ns (2 ns period).
Reset: Active-high synchronous reset (expected_output <= 1'b0 when reset == 1).
#Assumptions: Ideal functional RTL simulation using synthetic test data; setup/hold and synthesis checks are not included.   How to RunAdd src/task1.v and tb/task1_tb.v with task1_tb as the top module.
Run behavioral simulation until $finish[cite: 1]. 
#3. Check the$monitor output and waveform in evidence/waveform_task1.png. 
#Validation Cases (Synthetic Data)
t02 (missing input): reset = 0, input_a = 0, enable = 0 -> 1, input_b left unassigned initially. Expected expected_output: 0. Observed: 0. Evidence: tb/task1_tb.v, $monitor log, and evidence/waveform_task1.png. 
t01 (normal input): reset = 0, enable = 0, input_a = 0, input_b = 1, then input_a = 1, input_b = 1 before reset = 1 is asserted. Expected expected_output: 0 on non-11/low-enable/reset cycles. Observed: 0. Evidence: tb/task1_tb.v, $monitor log, and evidence/waveform_task1.png.
t03 (constraint violation): input_a driven to x and input_b driven to z. Expected expected_output: 0 (or flagged as invalid/violation). Observed: 0. Evidence: tb/task1_tb.v, $monitor log, and evidence/waveform_task1.png. 
#Limitations and HygieneLimitations:
Functional simulation only (no synthesis, STA, or setup/hold timing); 
casex can treat x/z as wildcards. 
Hygiene: Synthetic test data only; no passwords, API keys, personal/student/customer records, or confidential files
          
