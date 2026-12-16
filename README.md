# swynex_task1
specific logic design with proper clock/reset conditions.for this task i used xilinx vivado tool for design and simulations,successfully generated simulated waveforms 
#truth table 
input A    input B    Enable  expected output
  0          0         0         0
  0          1         0         0
  1          0         0         0
  1          1         0         0
  0          0         1         0
  0          1         1         0
  1          0         1         0
  1          1         1         1

  ## 3.clock and reset assumptions
     *positive edge triggered clock is used
     *active high reset signal
     *inputs are asynchronous to the clock
 ### tools used are
     *vivado 2024.2 [design and simulation]
     *operating system [linux]

          
