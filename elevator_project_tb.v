module elevator_project_tb;

reg clk;
reg reset;
reg [3:0] req;
wire [1:0] floor;
wire direction;
wire door;

elevator_project DUT (
    .clk(clk),
    .reset(reset),
    .req(req),
    .floor(floor),
    .direction(direction),
    .door(door)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    req = 4'b0000;

    #10 reset = 0;

    // Request floor 2
    #10 req = 4'b0100;
    #10 req = 4'b0000;

    // Request floor 3
    #40 req = 4'b1000;
    #10 req = 4'b0000;

    // Request floor 1
    #40 req = 4'b0010;
    #10 req = 4'b0000;

    #100 $stop;
end

endmodule
