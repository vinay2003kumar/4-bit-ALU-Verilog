//Addition
module Add(
    input [3:0] A, B,
    output [7:0] Result
);
    assign Result = A + B;
endmodule

//Subtraction
module Subtract(
    input [3:0] A, B,
    output [7:0] Result
);
    assign Result = A - B;
endmodule

//Multiply
module Multiply(
    input [3:0] A, B,
    output [7:0] Result
);
    assign Result = A * B;
endmodule

//Comparotor
module Comparator(
    input [3:0] A,
    input [3:0] B,
    output reg A_grt_B,
    output reg A_lss_B,
    output reg A_eq_B
);

always @(*) begin
    if (A > B) begin
        A_grt_B = 1'b1;
        A_lss_B = 1'b0;
        A_eq_B = 1'b0;
    end
    else if (A < B) begin
        A_lss_B = 1'b1;
        A_grt_B = 1'b0;
        A_eq_B = 1'b0;
    end
    else if (A == B) begin
        A_eq_B = 1'b1;
        A_grt_B = 1'b0;
        A_lss_B = 1'b0;
    end
    else begin
        A_grt_B = 1'b0;
        A_lss_B = 1'b0;
        A_eq_B = 1'b0;
    end
end
endmodule

//Bitwise AND
module and2(
    input [3:0] A, B,
    output [7:0] Result
);
    assign Result = {4'b0000, (A & B)};
endmodule

//Bitwise OR
module OR2(
    input [3:0] A, B,
    output [7:0] Result
);
    assign Result = {4'b0000, (A | B)};
endmodule

//Bitwise XOR
module XOR2(
    input [3:0] A, B,
    output [7:0] Result
);
    assign Result = {4'b0000, (A ^ B)};
endmodule

//ALU Module
module ALU_4(
    input [3:0] A,
    input [3:0] B,
    input [2:0] ALU_Sel,
    output reg A_grt_B,
    output reg A_lss_B,
    output reg A_eq_B,
    output reg [7:0] Result,
    output reg NOP
);
wire [3:0] and_out, or_out, xor_out, add_out, subtract_out, multiply_out;
wire flag1, flag2, flag3;
Add uut1 (.A(A), .B(B), .Result(add_out));
Subtract uut2 (.A(A), .B(B), .Result(subtract_out));
Multiply uut3 (.A(A), .B(B), .Result(multiply_out));
Comparator uut4 (.A(A), .B(B), .A_grt_B(flag1), .A_lss_B(flag2), .A_eq_B(flag3));
OR2 uut5 (.A(A), .B(B), .Result(or_out));
and2 uut6 (.A(A), .B(B), .Result(and_out));
XOR2 uut7 (.A(A), .B(B), .Result(xor_out));
always @(*) begin
    Result = 8'b00000000;
    NOP = 1'b0;
    A_grt_B = 1'b0;
    A_lss_B = 1'b0;
    A_eq_B = 1'b0;
    case (ALU_Sel)
        3'b000 : Result = add_out;
        3'b001 : Result = subtract_out;
        3'b010 : begin
            Result = multiply_out;
            A_grt_B = flag1;
            A_lss_B = flag2;
            A_eq_B = flag3;
        end
        3'b011 : Result = and_out;
        3'b100 : Result = or_out;
        3'b101 : Result = xor_out;
        3'b110 : NOP = 1'bx;
        3'b111 : NOP = 1'bx;

    endcase
end
endmodule
