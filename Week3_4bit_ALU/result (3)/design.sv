module parallel_AS(
  input A,
  input B,
  input SUB,
  input Cin,
  output S,
  output Cout
);
  
  wire B1;
  
  assign B1 = B ^ SUB;
  assign S = (A ^ B1) ^ Cin;
  assign Cout = (Cin & (A ^ B1)) |(A & B1);
  
endmodule

module arithmetic_unit(
  input [3:0]A,
  input [3:0]B,
  input SUB,
  output [3:0]S,
  output Cout
);
  
  logic C1;
  logic C2;
  logic C3;
  
  parallel_AS PAS1(
    .A(A[0]),
    .B(B[0]),
    .SUB(SUB),
    .Cin(SUB),
    .S(S[0]),
    .Cout(C1)
  );
  
  parallel_AS PAS2(
    .A(A[1]),
    .B(B[1]),
    .SUB(SUB),
    .Cin(C1),
    .S(S[1]),
    .Cout(C2)
  );
  
  parallel_AS PAS3(
    .A(A[2]),
    .B(B[2]),
    .SUB(SUB),
    .Cin(C2),
    .S(S[2]),
    .Cout(C3)
  );
  
  parallel_AS PAS4(
    .A(A[3]),
    .B(B[3]),
    .SUB(SUB),
    .Cin(C3),
    .S(S[3]),
    .Cout(Cout)
  );
  
endmodule

module logic_unit(
  input [3:0]A,
  input [3:0]B,
  input [1:0]L_SEL,
  output reg [3:0]L_OUT
);
  
  reg [3:0]And_result;
  reg [3:0]Or_result;
  reg [3:0]Xor_result;
  
  always @(*) begin
    
    And_result = A & B;
    Or_result = A | B;
    Xor_result = A ^ B;
    
    case (L_SEL)
      
      2'b00: L_OUT = And_result;
      2'b01: L_OUT = Or_result;
      2'b10: L_OUT = Xor_result;
      default: L_OUT = 4'b0000;
      
    endcase
    
  end
  
endmodule

module shift_unit(
  input [3:0]A,
  input [1:0]B,
  input SH_SEL,
  output reg SH_CARRY,
  output reg [3:0]SH_OUT
);
  
  reg [3:0]Left_result;
  reg [3:0]Right_result;
  
  always @(*) begin
    
    Left_result = A << B[1:0];
    Right_result = A >> B[1:0];
    
    case (SH_SEL)
      
      1'b0: begin 
        if (B == 0) begin
          
          SH_OUT = A;
          SH_CARRY = 1'b0;
          
        end
        
        else begin
          
          SH_OUT = Left_result;
          SH_CARRY = A[4 - B];
          
        end
        
      end
        
      1'b1: begin
        
        if (B == 0) begin
          
          SH_OUT = A;
          SH_CARRY = 1'b0;
          
        end
          
        else begin
          
          SH_OUT = Right_result;
          SH_CARRY = A[B - 1];
          
        end
        
      end
      
      default: begin
        
        SH_OUT = 4'b0000; 
        SH_CARRY = 1'b0;
      
      end
      
    endcase
    
  end
        
endmodule

module alu(
  input [3:0]A,
  input [3:0]B,
  input [2:0]OPCODE,
  output reg [3:0]RESULT,
  output reg ZERO,
  output reg CARRY,
  output reg OVERFLOW
);
  
  wire [3:0]AR_RESULT;
  wire AR_CARRY;
  wire [3:0]L_RESULT;
  wire [3:0]SH_RESULT;
  wire SH_CARRY;
  reg SUB;
  reg [1:0]L_SEL;
  reg SH_SEL;
  
  always @(*) begin
    
    case (OPCODE)
      
      3'b000: begin
        
        SUB = 0;
        L_SEL = 2'b00;
        SH_SEL = 0;
        
      end
      
      3'b001: begin
        
        SUB = 1;
        L_SEL = 2'b00;
        SH_SEL = 0;
        
      end
      
      3'b010: begin
        
        SUB = 0;
        L_SEL = 2'b00;
        SH_SEL = 0;
        
      end
      
      3'b011: begin
        
        SUB = 0;
        L_SEL = 2'b01;
        SH_SEL = 0;
        
      end
      
      3'b100: begin
        
        SUB = 0;
        L_SEL = 2'b10;
        SH_SEL = 0;
        
      end
      
      3'b101: begin
        
        SUB = 0;
        L_SEL = 2'b00;
        SH_SEL = 0;
        
      end
      
      3'b110: begin
        
        SUB = 0;
        L_SEL = 2'b00;
        SH_SEL = 1;
        
      end
      
      default: begin
        
        SUB = 0;
        L_SEL = 2'b00;
        SH_SEL = 0;
        
      end
      
    endcase
    
  end
  
  arithmetic_unit AU(
    .A(A),
    .B(B),
    .SUB(SUB),
    .S(AR_RESULT),
    .Cout(AR_CARRY)
  );
  
  logic_unit LU(
    .A(A),
    .B(B),
    .L_SEL(L_SEL),
    .L_OUT(L_RESULT)
  );
  
  shift_unit SU(
    .A(A),
    .B(B[1:0]),
    .SH_SEL(SH_SEL),
    .SH_CARRY(SH_CARRY),
    .SH_OUT(SH_RESULT)
  );
  
  always @(*) begin
    
    case (OPCODE)
      
      3'b000: RESULT = AR_RESULT;
      
      3'b001: RESULT = AR_RESULT;
      
      3'b010: RESULT = L_RESULT;
      
      3'b011: RESULT = L_RESULT;
      
      3'b100: RESULT = L_RESULT;
      
      3'b101: RESULT = SH_RESULT;
      
      3'b110: RESULT = SH_RESULT;
      
      default: RESULT = 4'b0000;
      
    endcase
    
    if (RESULT == 0) begin
      
      ZERO = 1'b1;
      
    end
    
    else begin
      
      ZERO = 1'b0;
      
    end
    
  end
  
  always @(*) begin
    
    case (OPCODE)
      
      3'b000: CARRY = AR_CARRY;
      
      3'b001: CARRY = AR_CARRY;
      
      3'b010: CARRY = 1'b0;
      
      3'b011: CARRY = 1'b0;
      
      3'b100: CARRY = 1'b0;
      
      3'b101: CARRY = SH_CARRY;
      
      3'b110: CARRY = SH_CARRY;
      
      default: CARRY = 1'b0;
      
    endcase
      
  end
  
  always @(*) begin
    
    case (OPCODE)
      
      3'b000: OVERFLOW = (~(A[3] ^ B[3]) & (A[3] ^ AR_RESULT[3]));
      
      3'b001: OVERFLOW = ((A[3] ^ B[3]) & (A[3] ^ AR_RESULT[3]));
      
      3'b010: OVERFLOW = 1'b0;
      
      3'b011: OVERFLOW = 1'b0;
      
      3'b100: OVERFLOW = 1'b0;
      
      3'b101: OVERFLOW = 1'b0;
      
      3'b110: OVERFLOW = 1'b0;
      
      default: OVERFLOW = 1'b0;
      
    endcase
      
  end
  
endmodule