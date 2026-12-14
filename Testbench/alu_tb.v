
`timescale 1ns/1ps

module ALU_4_tb;

    // Inputs
    reg [3:0] A, B;
    reg [2:0] ALU_Sel;

    // Outputs
    wire A_grt_B, A_lss_B, A_eq_B;
    wire [7:0] Result;
    wire NOP;

    // Instantiate ALU
    ALU_4 uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .A_grt_B(A_grt_B),
        .A_lss_B(A_lss_B),
        .A_eq_B(A_eq_B),
        .Result(Result),
        .NOP(NOP)
    );

    initial begin

        $monitor("Time=%0t | A=%d | B=%d | Sel=%b | Result=%d | Greater=%b | Less=%b | Equal=%b | NOP=%b",
                  $time, A, B, ALU_Sel, Result,
                  A_grt_B, A_lss_B, A_eq_B, NOP);

        // Test 1: Addition
        A = 4'd5; B = 4'd3; ALU_Sel = 3'b000;
        #10;

        // Test 2: Subtraction
        A = 4'd9; B = 4'd4; ALU_Sel = 3'b001;
        #10;

        // Test 3: Multiplication
        A = 4'd2; B = 4'd3; ALU_Sel = 3'b010;
        #10;

        // Test 4: AND
        A = 4'b1100; B = 4'b1010; ALU_Sel = 3'b011;
        #10;

        // Test 5: OR
        A = 4'b1100; B = 4'b1010; ALU_Sel = 3'b100;
        #10;

        // Test 6: XOR
        A = 4'b1100; B = 4'b1010; ALU_Sel = 3'b101;
        #10;

        // Test 7: NOP
        A = 4'd5; B = 4'd2; ALU_Sel = 3'b110;
        #10;

        // Test 8: NOP
        A = 4'd7; B = 4'd3; ALU_Sel = 3'b111;
        #10;

        // Additional Comparator Tests

        // A > B
        A = 4'd9; B = 4'd4; ALU_Sel = 3'b010;
        #10;

        // A < B
        A = 4'd2; B = 4'd8; ALU_Sel = 3'b010;
        #10;

        // A = B
        A = 4'd6; B = 4'd6; ALU_Sel = 3'b010;
        #10;

        $finish;

    end

endmodule
