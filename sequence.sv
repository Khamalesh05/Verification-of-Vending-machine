class vend_sequence extends uvm_sequence#(vend_seq_item);

  `uvm_object_utils(vend_sequence)
  
  function new(string name = "vend_sequence");
    super.new(name);
  endfunction
  
  virtual task body();
      req = vend_seq_item::type_id::create("req");
      
      start_item(req);
      assert(req.randomize() with {op==send_5;empty_type==no_empty;});
      finish_item(req);
      `uvm_info("SEQ","seq1 running",UVM_LOW)
      
      start_item(req);
      assert(req.randomize() with {op==send_10;empty_type==no_empty;});
      finish_item(req);
      `uvm_info("SEQ","seq2 running",UVM_LOW)
      
      start_item(req);
      assert(req.randomize() with {op==send_25;empty_type==no_empty;});
      finish_item(req);
      `uvm_info("SEQ","seq3 running",UVM_LOW)
      
      start_item(req);
      assert(req.randomize() with {op==send_10;empty_type==no_empty;});
      finish_item(req);
      `uvm_info("SEQ","seq4 running",UVM_LOW)
      
      start_item(req);
      assert(req.randomize() with {op==send_25;empty_type==no_empty;});
      finish_item(req);
      `uvm_info("SEQ","seq5 running",UVM_LOW)
      
      start_item(req);
      assert(req.randomize() with {op==buy;empty_type==no_empty;});
      finish_item(req);
      `uvm_info("SEQ","seq6 running",UVM_LOW)

      start_item(req);
      assert(req.randomize() with {op==return_coin;empty_type==empty_10;});
      finish_item(req);
      `uvm_info("SEQ","seq7 running",UVM_LOW)
      
      start_item(req);
      assert(req.randomize() with {op==return_coin;empty_type==empty_5;});
      finish_item(req);
      `uvm_info("SEQ","seq8 running",UVM_LOW)


      start_item(req);
      assert(req.randomize() with {op==return_coin;empty_type==no_empty;});
      finish_item(req);
      `uvm_info("SEQ","seq9 running",UVM_LOW)
      
      #2000;

  endtask
endclass

class reset_seq extends uvm_sequence#(vend_seq_item);
  
  bit [3:0] reset_duration;

  // Virtual Interface
  virtual vend_if vif;

  `uvm_object_utils(reset_seq)

  function new(string name = "reset_seq");
    super.new(name);
  endfunction
  
  virtual task body();
     void'(randomize(reset_duration));
     vif.TB.rst <= 1'b0;
     #reset_duration;
     vif.TB.rst <=1'b1;
     #reset_duration;
     vif.TB.rst <=1'b0;

  endtask
endclass
