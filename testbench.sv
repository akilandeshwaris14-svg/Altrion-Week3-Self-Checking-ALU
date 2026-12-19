module testbench;
 reg [3:0] a,b;
 reg [2:0] opcode;
 wire [3:0] result;
 wire zero,carry,overflow;
 integer errors;
 alu DUT(.a(a),.b(b),.opcode(opcode),.result(result),.zero(zero),.carry(carry),.overflow(overflow));
 task check;
  input [3:0] er;
  input ez,ec,ev;
  input [8*24-1:0] name;
  begin
   if(result!==er || zero!==ez || carry!==ec || overflow!==ev) begin
    $display("FAIL %0s got=%b Z=%b C=%b V=%b expected=%b Z=%b C=%b V=%b",name,result,zero,carry,overflow,er,ez,ec,ev);
    errors=errors+1;
   end else $display("PASS %0s",name);
  end
 endtask
 initial begin
  $dumpfile("dump.vcd"); $dumpvars(0,testbench); errors=0;
  a=5;b=3;opcode=0;#10;check(8,0,0,0,"ADD 5+3");
  a=15;b=1;opcode=0;#10;check(0,1,1,0,"ADD carry");
  a=7;b=1;opcode=0;#10;check(8,0,0,1,"ADD overflow");
  a=5;b=3;opcode=1;#10;check(2,0,1,0,"SUB 5-3");
  a=4;b=4;opcode=1;#10;check(0,1,1,0,"SUB zero");
  a=3;b=5;opcode=1;#10;check(14,0,0,0,"SUB borrow");
  a=8;b=1;opcode=1;#10;check(7,0,1,1,"SUB overflow");
  a=5;b=3;opcode=2;#10;check(1,0,0,0,"AND");
  a=5;b=3;opcode=3;#10;check(7,0,0,0,"OR");
  a=5;b=3;opcode=4;#10;check(6,0,0,0,"XOR");
  a=9;b=0;opcode=5;#10;check(2,0,1,0,"Left shift");
  a=9;b=0;opcode=6;#10;check(4,0,1,0,"Right shift");
  a=5;b=3;opcode=7;#10;check(0,1,0,0,"Reserved opcode");
  if(errors==0) $display("ALL ALU TESTS PASSED!");
  else $display("FAILED TESTS = %0d",errors);
  $finish;
 end
endmodule
