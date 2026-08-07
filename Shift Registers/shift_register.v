module shift_register(
    input clk,
    input reset,
    input serial_in,
    output reg [3:0] q,
    output serial_out
);

always @(posedge clk)
begin
    if(reset)
        q <= 4'b0000;
    else
        q <= {serial_in, q[3:1]};
end

assign serial_out = q[0];

endmodule