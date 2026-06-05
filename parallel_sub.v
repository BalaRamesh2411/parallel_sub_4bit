`include "full_adder.v"
module parallel_sub(A,B,Cin,borrow,diff);
input [3:0]A;
input [3:0]B;
input Cin;
output [3:0]diff;
output [3:0]borrow;

wire l0,l1,l2,l3;

assign l0 = ~(B[0]);
assign l1 = ~(B[1]);
assign l2 = ~(B[2]);
assign l3 = ~(B[3]);

full_adder fa0(.A(A[0]),.B(l0),.Cin(Cin),.Sum(diff[0]),.Cout(borrow[0]));
full_adder fa1(.A(A[1]),.B(l1),.Cin(borrow[0]),.Sum(diff[1]),.Cout(borrow[1]));
full_adder fa2(.A(A[2]),.B(l2),.Cin(borrow[1]),.Sum(diff[2]),.Cout(borrow[2]));
full_adder fa3(.A(A[3]),.B(l3),.Cin(borrow[2]),.Sum(diff[3]),.Cout(borrow[3]));

endmodule
