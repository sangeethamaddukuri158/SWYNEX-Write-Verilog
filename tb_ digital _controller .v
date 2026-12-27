`timescale 1ns/1ps

module tb_digital_controller;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire output_y;

    integer errors;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    task check_result;
        input expected;
        input [255:0] test_name;
        begin
            #1;
            if (output_y === expected) begin
                $display("PASS: %0s | expected=%b observed=%b",
                         test_name, expected, output_y);
            end else begin
                $display("FAIL: %0s | expected=%b observed=%b",
                         test_name, expected, output_y);
                errors = errors + 1;
            end
        end
    endtask

    initial begin
        errors = 0;

        // Normal case from practice-data.csv: T08
        reset = 0; enable = 1; input_a = 1; input_b = 1;
        check_result(1'b1, "Normal input (T08)");

        // Missing-input simulation: input_b is unconnected/high impedance.
        // With the other conditions enabled, the output should be unknown (X).
        reset = 0; enable = 1; input_a = 1; input_b = 1'bz;
        #1;
        if (output_y === 1'bx)
            $display("PASS: Missing input | expected=x observed=%b", output_y);
        else begin
            $display("FAIL: Missing input | expected=x observed=%b", output_y);
            errors = errors + 1;
        end

        // Constraint violation: reset is unknown, not a valid binary input.
        reset = 1'bx; enable = 1; input_a = 1; input_b = 1;
        #1;
        if (output_y === 1'bx)
            $display("PASS: Constraint violation (non-binary reset) | expected=x observed=%b", output_y);
        else begin
            $display("FAIL: Constraint violation (non-binary reset) | expected=x observed=%b", output_y);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("\nALL VALIDATION TESTS PASSED");
        else
            $display("\nVALIDATION FAILED: %0d error(s)", errors);

        $finish;
    end

endmodule
