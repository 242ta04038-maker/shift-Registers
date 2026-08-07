`timescale 1ns/1ps

module shift_register_tb;

reg clk;
reg reset;
reg serial_in;

wire [3:0] q;
wire serial_out;

shift_register uut(
    .clk(clk),
    .reset(reset),
    .serial_in(serial_in),
    .q(q),
    .serial_out(serial_out)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    serial_in = 0;

    #10 reset = 0;

    // Input sequence: 1,0,1,1,0,1
    serial_in = 1; #10;
    serial_in = 0; #10;
    serial_in = 1; #10;
    serial_in = 1; #10;
    serial_in = 0; #10;
    serial_in = 1; #10;

    #20;
    $finish;
end

initial begin
    $monitor("Time=%0t Input=%b Register=%b Output=%b",
             $time, serial_in, q, serial_out);
end

endmodule