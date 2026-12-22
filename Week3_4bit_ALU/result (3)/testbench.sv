module testbench();
  
  logic [3:0]A;
  logic [3:0]B;
  logic [2:0]OPCODE;
  logic [3:0]RESULT;
  logic ZERO;
  logic CARRY;
  logic OVERFLOW;
  
  logic [3:0]ex_RESULT;
  logic [4:0]ex_sum;
  logic signed [4:0] A_ext;
  logic signed [4:0] B_ext;
  logic signed [4:0] ex_signed;
  logic ex_ZERO;
  logic ex_CARRY;
  logic ex_OVERFLOW;
  integer pass_counter = 0;
  integer fail_counter = 0;
  
  alu dut(
    .A(A),
    .B(B),
    .OPCODE(OPCODE),
    .RESULT(RESULT),
    .ZERO(ZERO),
    .CARRY(CARRY),
    .OVERFLOW(OVERFLOW)
  );
  
  initial
    
    begin
      
      $monitor("Time = %0t | A = %b | B = %b | OPCODE = %b | RESULT = %b | ZERO = %b | CARRY = %b | OVERFLOW = %b", $time, A, B, OPCODE, RESULT, ZERO, CARRY, OVERFLOW);
      $dumpfile("filename.vcd");
      $dumpvars(0, testbench);
      
      for(int i = 0; i < 16; i++) begin
        
        for(int j = 0; j< 16; j++) begin
          
          for(int k = 0; k < 8; k++) begin
            
            A = i;
            
            B = j;
            
            OPCODE = k;
            
            #10;
            
            if (RESULT == ex_RESULT && ZERO == ex_ZERO && CARRY == ex_CARRY && OVERFLOW == ex_OVERFLOW) begin
              
              $display("A = %b | B = %b | OPCODE = %b | RESULT = %b | ex_RESULT = %b | ZERO = %b | ex_ZERO = %b | CARRY = %b | ex_CARRY = %b | OVERFLOW = %b | ex_OVERFLOW = %b | PASS", A, B, OPCODE, RESULT, ex_RESULT, ZERO, ex_ZERO, CARRY, ex_CARRY, OVERFLOW, ex_OVERFLOW);
              pass_counter = pass_counter + 1;
              
            end
            
            else begin
              
              $display("A = %b | B = %b | OPCODE = %b | RESULT = %b | ex_RESULT = %b | ZERO = %b | ex_ZERO = %b | CARRY = %b | ex_CARRY = %b | OVERFLOW = %b | ex_OVERFLOW = %b | FAIL", A, B, OPCODE, RESULT, ex_RESULT, ZERO, ex_ZERO, CARRY, ex_CARRY, OVERFLOW, ex_OVERFLOW);
              fail_counter = fail_counter + 1;
              
            end
            
          end
          
        end
        
      end
      
      if (pass_counter == 2048 && fail_counter == 0) begin
        
        $display("PASS, with PASSED Testcases = %0d", pass_counter);
        
      end
        
      else begin
          
        $display("FAIL with FAILED Testcases = %0d", fail_counter);
        
      end
      
      $finish;
      
    end
  
  always @(*) begin
    
    A_ext = {A[3], A};
    B_ext = {B[3], B};
      
    case (OPCODE)
      
      3'b000: begin
        
        ex_RESULT = A + B;
        ex_sum = {1'b0, A} + {1'b0, B};
        ex_CARRY = ex_sum[4];
        ex_signed = A_ext + B_ext;
        ex_OVERFLOW = (ex_signed < -8) |(ex_signed > 7);
        
      end
      
      3'b001: begin 
        
        ex_RESULT = A - B;
        ex_sum = {1'b0, A} - {1'b0, B};
        ex_CARRY = ~ex_sum[4];
        ex_signed = A_ext - B_ext;
        ex_OVERFLOW = (ex_signed < -8) |(ex_signed > 7);
        
      end
      
      3'b010: begin 
        
        ex_RESULT = A & B;
        ex_CARRY = 1'b0;
        ex_OVERFLOW = 1'b0;
        
      end
      
      3'b011: begin 
        
        ex_RESULT = A | B;
        ex_CARRY = 1'b0;
        ex_OVERFLOW = 1'b0;
      
      end
      
      3'b100: begin
        
        ex_RESULT = A ^ B;
        ex_CARRY = 1'b0;
        ex_OVERFLOW = 1'b0;
      
      end
      
      3'b101: begin 
        
        if (B[1:0] == 0) begin
          
          ex_RESULT = A;
          ex_CARRY = 1'b0;
          
        end
        
        else begin
          
          ex_RESULT = A << B[1:0];
          ex_CARRY = A[4 - B[1:0]];
          
        end
        
        ex_OVERFLOW = 1'b0;
        
      end
      
      3'b110: begin 
        
        if (B[1:0] == 0) begin
          
          ex_RESULT = A;
          ex_CARRY = 1'b0;
          
        end
        
        else begin
          
          ex_RESULT = A >> B[1:0];
          ex_CARRY = A[B[1:0] - 1];
          
        end
        
        ex_OVERFLOW = 1'b0;
      
      end
      
      default: begin
        
        ex_RESULT = 4'b0000;
        ex_CARRY = 1'b0;
        ex_OVERFLOW = 1'b0;
      
      end
        
    endcase
    
    if (ex_RESULT == 0) begin
      
      ex_ZERO = 1'b1;
      
    end
    
    else begin
      
      ex_ZERO = 1'b0;
      
    end
       
  end
  
endmodule
