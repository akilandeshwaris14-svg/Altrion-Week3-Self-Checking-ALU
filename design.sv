// Altrion Internship Week 2 - 4-bit ALU
module alu (
 input [3:0] a,b,
 input [2:0] opcode,
 output reg [3:0] result,
 output reg zero,carry,overflow
);
 reg [4:0] temp;
 always @(*) begin
  result=0; carry=0; overflow=0; temp=0;
  case(opcode)
   3'b000: begin
    temp={1'b0,a}+{1'b0,b};
    result=temp[3:0]; carry=temp[4];
    overflow=(~(a[3]^b[3])) & (result[3]^a[3]);
   end
   3'b001: begin
    temp={1'b0,a}+{1'b0,~b}+5'b00001;
    result=temp[3:0]; carry=temp[4];
    overflow=(a[3]^b[3]) & (result[3]^a[3]);
   end
   3'b010: result=a&b;
   3'b011: result=a|b;
   3'b100: result=a^b;
   3'b101: begin result=a<<1; carry=a[3]; end
   3'b110: begin result=a>>1; carry=a[0]; end
   3'b111: result=0;
   default: result=0;
  endcase
  zero=(result==0);
 end
endmodule
