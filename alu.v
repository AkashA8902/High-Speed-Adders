`timescale 1ns/1ps

module alu #(
    parameter DATA_WIDTH = 4,
    parameter SHIFT = 2 //use this value for doing shift operation
) (
    input [DATA_WIDTH-1:0] x,
    input [DATA_WIDTH-1:0] y,
    input [3:0] ALUctrl,
    output reg [DATA_WIDTH-1:0] out_result,
    output reg n_flag,
    output reg z_flag,
    output reg c_flag,
    output reg v_flag
);

    reg [DATA_WIDTH-1:0] logic_out;     // MUX2 output
    reg [DATA_WIDTH-1:0] shift_out;     // MUX1 output
    reg [DATA_WIDTH-1:0] slt_out;       // SLT output
    reg [DATA_WIDTH-1:0] mux3_out;      // Output from MUX3
    //reg [DATA_WIDTH-1:0] mux4_out;      // Final output from MUX4

    wire [DATA_WIDTH-1:0] y_mod;        // Y or ~Y via XOR
    wire adder_cin;
    wire [DATA_WIDTH-1:0] adder_result;
    wire carry_out;

    // Prepare modified Y and adder input
    assign y_mod = y ^ {DATA_WIDTH{ALUctrl[2]}};  // XOR for invert if b2=1
    assign adder_cin = ALUctrl[2];
    assign {carry_out, adder_result} = x + y_mod + adder_cin;

always@(*)
begin
    
    // Default flags
        c_flag = 0;
        v_flag = 0;

        // Logic + Arithmetic block (MUX2)
        case (ALUctrl[1:0])
            2'b00: logic_out = x & y;    // AND
            2'b01: logic_out = x | y;    // OR
            2'b10: begin                 // ADD/SUB
                logic_out = adder_result;
                c_flag = carry_out;
                v_flag = (~(x[DATA_WIDTH-1] ^ y_mod[DATA_WIDTH-1])) & (x[DATA_WIDTH-1] ^ adder_result[DATA_WIDTH-1]);
            end
            2'b11: logic_out = x ^ y;    // XOR
            default: logic_out = 0;
        endcase    
//Write your code here

//Implement AND, OR, ADDER/SUB, XOR
//This part has 8 points

    case (ALUctrl[3:2])
            2'b01: shift_out = x << SHIFT;           // SLL
            2'b10: shift_out = x >> SHIFT;           // SRL
            2'b11: shift_out = (x) >>> SHIFT; // SRA
            default: shift_out = 0;
        endcase
    
    // SLT result
         if (ALUctrl == 4'b1110) begin
            slt_out = (x < y) ? 4'b0001 : 4'b0000;
            v_flag = 1'b0;
            c_flag = 1'b0;
        end

        // MUX3: Select between logic_out and SLT
        // If b3 = 0 → logic block result; b3 = 1 → SLT
        mux3_out = (ALUctrl[3]) ? slt_out : logic_out;

//Implement SLL, SRL, SRA
//This part has 5 points

    // MUX4: Select between shift_out (MUX1) and mux3_out (MUX3)
        if (ALUctrl == 4'b1110) begin
            out_result = slt_out;  // SLT operation
        end else if (ALUctrl[3:2] == 2'b01 || ALUctrl[3:2] == 2'b10 || ALUctrl[3:2] == 2'b11) begin
            out_result = shift_out; // SLL, SRL, SRA
        end else begin
            out_result = mux3_out;  // Normal logic/adder output
        end
        

        // Flags
        z_flag = (out_result == 0);
        n_flag = out_result[DATA_WIDTH-1];
    end
//The final result (last MUX)
//This part has 2 points

endmodule