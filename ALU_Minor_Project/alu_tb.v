`timescale 1ns / 1ps

module alu_tb;

reg [3:0] a;
reg [3:0] b;
reg [1:0] opcode;
reg clk;

wire [3:0] y;

alu_m1 uut(
    .a(a),
    .b(b),
    .opcode(opcode),
    .y(y)
);

always #5 clk = ~clk;

initial begin
    clk = 0;

    $monitor("Time=%0t a=%d b=%d opcode=%b y=%d",
             $time,a,b,opcode,y);

    a = 5;
    b = 3;
    opcode = 2'b00;
    #10;

    a = 5;
    b = 3;
    opcode = 2'b01;
    #10;

    a = 5;
    b = 3;
    opcode = 2'b11;
    #10;

    a = 5;
    b = 3;
    opcode = 2'b10;
    #10;

    $finish;
end

endmodule