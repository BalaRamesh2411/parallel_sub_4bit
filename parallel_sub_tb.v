`include "parallel_sub.v"
module tb;
reg [3:0]A;
reg  [3:0]B;
reg Cin;
wire  [3:0]diff;
wire [3:0]borrow;


parallel_sub dut (A, B, Cin, diff, borrow);

initial begin
	 $display("Start Simulation");
    $monitor("time=%0t A=%b B=%b Cin=%b | diff=%b borrow=%b",$time, A, B, Cin, diff, borrow);
	repeat(10) begin
      {A, B, Cin}=$random ;
      #10;
end
end

endmodule

