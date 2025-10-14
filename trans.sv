class vend_seq_item extends uvm_sequence_item; 
 
//data and control fields
typedef enum {send_5,send_10,send_25,return_coin,buy} op_e;
typedef enum {empty_25,empty_10,empty_5,no_empty} empty_e;
typedef enum {return_25,return_10,return_5,no_return} return_e;
rand op_e op;
rand empty_e empty_type;
bit [8:0] amount;
rand bit [16:0] delay;
return_e return_type;
 
constraint delay_c { if(op==send_5 || op==send_10 || op==send_25 || op == buy) delay inside {[30:50]};
                    else delay inside {[2000:3000]};};

function void post_randomize();
    if(!$value$plusargs("AMOUNT=%0d",amount))
        amount=50;
endfunction
`uvm_object_utils_begin(vend_seq_item)
  `uvm_field_int(amount,UVM_ALL_ON )
  `uvm_field_int(delay,UVM_ALL_ON )
  `uvm_field_enum(op_e,op,UVM_ALL_ON )
  `uvm_field_enum(empty_e,empty_type,UVM_ALL_ON )
  `uvm_field_enum(return_e,return_type,UVM_ALL_ON )
`uvm_object_utils_end
  
  //Constructor
  function new(string name = "vend_seq_item");
    super.new(name);
  endfunction
  
endclass
