`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Fortune Olose
// Engineer: AMD Technologies
// 
// Create Date: 07.01.2026 01:59:06
// Design Name: A Ripple Carry Counter Design
// Module Name: ripple_carry_counter
//////////////////////////////////////////////////////////////////////////////////
// We've defined the top-level module callled the ripple carry counter.
// It instantiates 4 T-Flipflops. Interconnections are 
// shown and should be followed in our notes.
module ripple_carry_counter(q, clk, reset);

output [3:0] q; // I/O signals and vector declarations defined in our module code.
    
input clk, reset; // I/O signals will be explained later.

// Four instances of the module T_FF are created. 
// Each has a unique name.
// Each instance is passed a set of signals.
// Notice, that each instance is a copy of the module T_FF.
T_FF tff0(q[0], clk, reset);
T_FF tff1(q[1], q[0], reset);
T_FF tff2(q[2], q[1], reset);
T_FF tff3(q[3], q[2], reset);

endmodule

// We need to define the module T_FF. It instantiates a D-flipflop. We assumed 
//  that module D-flipflop is defined elsewhere in the design. Refer
// to Figure 2-4 for interconnections.
module T_FF(q, clk, reset);

// Declarations to be explained later.
output q;
input clk, reset;
wire d;

D_FF dff0(q, d, clk, reset); // Instantiate D_FF. Call it dff0.
not n1(d,q); // not gate is a Verilog prmitive. Explained later. 

endmodule

// module D_FF with synchronous reset
module D_FF(q, d, clk, reset);

output q;
input d, clk, reset;
reg q;
// Lots of new constructs. Ignore the functionality of the constructs.
// Concentrate on how the dsign blocxk is built on a top-down fashion.
always @(posedge reset or negedge clk)
if (reset)
    q = 1'b0;
// module D_FF with synchronous reset
else
    q = d;
    
endmodule

module stimulus;

reg clk;
reg reset;
wire[3:0] q;

// instantiate the design block
ripple_carry_counter r1(q, clk, reset);

// Control the clk signal that drive the design block. Cuycle time = 10;
initial 
       clk = 1'b0; // set clk to 0.
always
       #5 clk = ~clk; // toggle clk every 5 time units. 
       
// Control the reset signal that drives the design block.
// reset is asserted from 0 to 20 and from 200 to 220.
initial 
begin
       reset = 1'b1;
       #15 reset = 1'b0;
       #180 reset = 1'b1;
       #10 reset = 1'b0;
       #20 $finish; // terminate the simulation.
end

// Monitor the output.
initial 
    $monitor($time, " Output q = %d", q);
    
endmodule 
