module mux_2x1_tb;

    logic a;
    logic b;
    logic sel;
    logic y;

    logic expected_y;

    // DUT Instantiation
    mux_2x1 dut (
        .a   (a),
        .b   (b),
        .sel (sel),
        .y   (y)
    );

    initial begin

        // Generate waveform for EPWave
        $dumpfile("dump.vcd");
      $dumpvars(1, mux_2x1_tb);

        $display("-------------------------------------------");
        $display(" sel   a   b   |   y   expected   Result");
        $display("-------------------------------------------");

        // Automatically test all input combinations
        for (int i = 0; i < 8; i++) begin

            {sel, a, b} = i;

            #10;

            // Calculate expected output
            if (sel == 1'b0)
                expected_y = a;
            else
                expected_y = b;

            // Compare DUT output with expected output
            if (y === expected_y)
                $display("  %b    %b   %b   |   %b      %b      PASS",
                         sel, a, b, y, expected_y);
            else
                $display("  %b    %b   %b   |   %b      %b      FAIL",
                         sel, a, b, y, expected_y);

        end

        $display("-------------------------------------------");
        $display("Testing Completed");
        $display("-------------------------------------------");

        $finish;

    end

endmodule