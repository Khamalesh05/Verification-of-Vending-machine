import uvm_pkg::*;

`include "interface.sv"
`include "pkg.sv"
`include "vend_file"
//include "trans.sv"
//include "sequence.sv"
//include "driver.sv"
//include "monitor.sv"
//include "agent.sv"
//include "scoreboard.sv"
//include "env.sv"
//include "test.sv"
import vend_pkg::*;
module top;

bit clk;
always #5 clk=~clk;

vend_if if1(clk);

`ifdef vend0
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`elsif vend1
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`elsif vend2
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`elsif vend3
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`elsif vend4
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`elsif vend5
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`elsif vend6
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`elsif vend7
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);
    
`elsif vend8
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`elsif vend9
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`else
vend a1(clk,if1.rst,if1.detect_5 ,if1.detect_10,if1.detect_25 ,if1.amount ,if1.buy ,if1.return_coins 
,if1.empty_5 ,if1.empty_10 ,if1.empty_25 ,if1.ok ,if1.return_5 ,if1.return_10 ,if1.return_25);

`endif

initial begin
    $display("running test");
    run_test("test");
end

initial begin
    uvm_config_db#(virtual vend_if)::set(uvm_root::get(),"*","vif",if1);
    $dumpfile("dump.vcd"); 
    $dumpvars;
end
endmodule
