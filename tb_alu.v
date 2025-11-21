`timescale 1ns/1ps

module tb_alu #(
    parameter DATA_WIDTH = 4,
    parameter SHIFT = 2
) (
    
);

reg [DATA_WIDTH-1:0] x;
reg [DATA_WIDTH-1:0] y;
reg [3:0] ALUctrl;
wire [DATA_WIDTH-1:0] out_result;
wire n_flag, z_flag, c_flag, v_flag;


alu #(
    .DATA_WIDTH(DATA_WIDTH),
    .SHIFT(SHIFT)
) 
ALU_UT(
    .x(x),
    .y(y),
    .ALUctrl(ALUctrl),
    .out_result(out_result),
    .n_flag(n_flag),
    .z_flag(z_flag),
    .c_flag(c_flag),
    .v_flag(v_flag)
);

initial 
begin
    x = 4'b1001;
    y = 4'b0101;
    ALUctrl = 4'b0000;
    #10
    ALUctrl = 4'b0001;
    #10 
    ALUctrl = 4'b0010;
    #10
    ALUctrl = 4'b0011;
    #10
    ALUctrl = 4'b0110;
    #10
    ALUctrl = 4'b1110;
    #10
    ALUctrl = 4'b0111;
    #10 
    ALUctrl = 4'b1011;
    #10 
    ALUctrl = 4'b1111;
    #10
    x = 4'b0001;
    y = 4'b0111;
    ALUctrl = 4'b0000;
    #10
    ALUctrl = 4'b0001;
    #10 
    ALUctrl = 4'b0010;
    #10
    ALUctrl = 4'b0011;
    #10
    ALUctrl = 4'b0110;
    #10
    ALUctrl = 4'b1110;
    #10
    ALUctrl = 4'b0111;
    #10 
    ALUctrl = 4'b1011;
    #10 
    ALUctrl = 4'b1111;
    #10
    x = 4'b1010;
    y = 4'b1101;
    ALUctrl = 4'b0000;
    #10
    ALUctrl = 4'b0001;
    #10 
    ALUctrl = 4'b0010;
    #10
    ALUctrl = 4'b0011;
    #10
    ALUctrl = 4'b0110;
    #10
    ALUctrl = 4'b1110;
    #10
    ALUctrl = 4'b0111;
    #10 
    ALUctrl = 4'b1011;
    #10 
    ALUctrl = 4'b1111;
    #10
    x = 4'b1101;
    y = 4'b1111;
    ALUctrl = 4'b0000;
    #10
    ALUctrl = 4'b0001;
    #10 
    ALUctrl = 4'b0010;
    #10
    ALUctrl = 4'b0011;
    #10
    ALUctrl = 4'b0110;
    #10
    ALUctrl = 4'b1110;
    #10
    ALUctrl = 4'b0111;
    #10 
    ALUctrl = 4'b1011;
    #10 
    ALUctrl = 4'b1111;
    #10
    $finish;
end

endmodule