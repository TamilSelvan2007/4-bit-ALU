module testbench();
  
  logic [3:0]A;
  logic [3:0]B;
  logic Cin;
  logic [3:0]S;
  logic Cout;
  
  ripple_carry_adder dut(
    .A(A),
    .B(B),
    .Cin(Cin),
    .S(S),
    .Cout(Cout)
  );
  
  initial 
    begin
      $dumpfile("dump.vcd");
      $dumpvars(0,testbench);
      
      $monitor("Time = %0t | A = %b, B = %b, Cin = %b | Sum = %b | Carry = %b", $time, A, B, Cin, S, Cout);
      
      A = 4'b0001;
      B = 4'b1001;
      Cin = 0;
      
      #10;
      
      A = 4'b1111;
      B = 4'b0011;
      Cin = 1;
      
      #10;
      
      A = 4'b0101;
      B = 4'b0001;
      Cin = 0;
      
      #10;
      
      A = 4'b1010;
      B = 4'b1000;
      Cin = 1;
      
      #10;
      
      A = 4'b0010;
      B = 4'b0111;
      Cin = 0;
      
      #10;
      
      A = 4'b1011;
      B = 4'b1100;
      Cin = 1;
      
      #10;
      
      A = 4'b1101;
      B = 4'b1110;
      Cin = 0;
      
      #10;
      
      A = 4'b0000;
      B = 4'b0100;
      Cin = 1;
      
      #10;
  
    end 
  
endmodule