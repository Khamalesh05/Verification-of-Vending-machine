interface vend_if(input clk);

bit rst;
bit detect_5,detect_10,detect_25,
 buy ,return_coins, empty_5 ,empty_10 , empty_25 , ok , return_5 
, return_10 ,return_25;

bit [8:0] amount;
bit [8:0] total;

modport TB(input clk,ok,return_25,return_10,return_5,output detect_5,detect_10,detect_25,buy,return_coins,amount,empty_5,empty_10,empty_25,rst);
modport MONITOR(input clk,rst,ok,return_25,return_10,return_5, detect_5,detect_10,detect_25,buy,return_coins,amount,empty_5,empty_10,empty_25);
modport DUT_MON(input clk,rst,ok,return_25,return_10,return_5,return_coins,amount,buy);
//roperty empty_5_p;
//   @(posedge clk) $fell(empty_5) |-> ##[0:2000] ($rose(return_5) && !$rose(return_10) && !$rose(return_25));
//ndproperty
//
//roperty empty_10_p;
//   @(posedge clk) $fell(empty_10) |-> ##[0:2000] ($rose(return_10) && !$rose(return_5) && !$rose(return_25));
//ndproperty
//
//roperty empty_25_p;
//   @(posedge clk) $fell(empty_25) |-> ##[0:2000] ($rose(return_25) && !$rose(return_10) && !$rose(return_5));
//ndproperty
//
//roperty ok_p;
//   @(posedge clk) ($rose(buy) && total>=amount) |-> ##[0:200] $rose(ok);
//ndproperty
//
//MPTY_5 : assert property (empty_5_p) `uvm_info("INTF","return_5 is asserted in responds to empty_5",UVM_LOW)
//lse `uvm_error("ERR", "return_5 is not asserted in responds to empty_5");
//
//MPTY_10 : assert property (empty_10_p) `uvm_info("INTF","return_10 is asserted in responds to empty_10",UVM_LOW)
//lse `uvm_error("ERR"," return_10 is not asserted in responds to empty_10");
//
//MPTY_25 : assert property (empty_25_p) `uvm_info("INTF","return_25 is asserted in responds to empty_25",UVM_LOW)
//lse `uvm_error("ERR"," return_25 is not asserted in responds to empty_25");
//
//ssert property (ok_p)
//lse `uvm_error("ERR","OK corresponds to buy is not asserted");
//
//lways@(posedge detect_5 or posedge detect_25 or posedge detect_10) begin
//   if(detect_5) total+=5;
//   else if(detect_10) total+=10;
//   else total+=25;
//nd
//
//lways@(posedge ok) begin
//   total-=amount;
//   if(total==0) 
//       begin
//         $assertoff(0,EMPTY_5);
//         $assertoff(0,EMPTY_10);
//         $assertoff(0,EMPTY_25);
//       end
//nd
//
//lways@(posedge return_5 or posedge return_10 or posedge return_25) begin
//   assert(total>0) else `uvm_error("ERR", "total is less than 0 and return_* is invalid");
//   if(return_5) total-=5;
//   else if(return_10) total-=10;
//   else total-=25;
//nd

endinterface
