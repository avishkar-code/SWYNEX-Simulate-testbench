`timescale 1ns/1ps

module testbench;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire Y;

integer i;
integer pass_count;
integer fail_count;

reg [4:0] test_data [0:15];

digital_controller DUT (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .Y(Y)
);

initial begin

    pass_count = 0;
    fail_count = 0;

    // Practice data from supplied CSV
    // Format: reset, enable, input_a, input_b, expected_output

    test_data[0]  = 5'b00000;
    test_data[1]  = 5'b00010;
    test_data[2]  = 5'b00100;
    test_data[3]  = 5'b00110;
    test_data[4]  = 5'b01000;
    test_data[5]  = 5'b01010;
    test_data[6]  = 5'b01100;
    test_data[7]  = 5'b01111;
    test_data[8]  = 5'b10000;
    test_data[9]  = 5'b10010;
    test_data[10] = 5'b10100;
    test_data[11] = 5'b10110;
    test_data[12] = 5'b11000;
    test_data[13] = 5'b11010;
    test_data[14] = 5'b11100;
    test_data[15] = 5'b11110;

    $display("---------------------------------------------");
    $display(" DIGITAL CONTROLLER TESTBENCH SIMULATION");
    $display("---------------------------------------------");

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = test_data[i][4:1];

        #10;

        if (Y == test_data[i][0]) begin
            $display("TEST %02d | Expected: %b | Observed: %b | PASS",
                     i+1, test_data[i][0], Y);

            pass_count = pass_count + 1;
        end

        else begin
            $display("TEST %02d | Expected: %b | Observed: %b | FAIL",
                     i+1, test_data[i][0], Y);

            fail_count = fail_count + 1;
        end

    end

    $display("---------------------------------------------");
    $display("TOTAL TESTS : 16");
    $display("PASSED      : %0d", pass_count);
    $display("FAILED      : %0d", fail_count);
    $display("---------------------------------------------");

    $finish;

end

endmodule
